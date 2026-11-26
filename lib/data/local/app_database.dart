import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';

import '../../core/security/key_manager.dart';

part 'app_database.g.dart';

/// Stores the discreet habit alias, 480-day rewiring counters, and privacy preferences.
class HabitProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get alias => text().withDefault(const Constant('North Star'))();
  DateTimeColumn get startDate => dateTime().withDefault(currentDateAndTime)();
  IntColumn get cumulativeCleanDays => integer().withDefault(const Constant(0))();
  IntColumn get currentStreakDays => integer().withDefault(const Constant(0))();
  BoolColumn get scopeAcknowledged => boolean().withDefault(const Constant(false))();
  BoolColumn get biometricLockEnabled => boolean().withDefault(const Constant(true))();
}

/// Stores every urge resisted or relapse/fall with full thought, activity, audio, and spiritual context.
class CheckInLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(HabitProfiles, #id)();
  TextColumn get outcome => text()(); // 'resisted' | 'fall'
  IntColumn get intensity => integer()(); // 1..5
  TextColumn get thought => text()();
  TextColumn get priorActivity => text()();
  TextColumn get urgeRedirect => text().withDefault(const Constant(''))();
  TextColumn get musicMood => text().withDefault(const Constant('None'))();
  TextColumn get musicNote => text().withDefault(const Constant(''))();
  BoolColumn get readingBible => boolean().withDefault(const Constant(false))();
  BoolColumn get praying => boolean().withDefault(const Constant(false))();
  TextColumn get timeWindow => text().withDefault(const Constant('Late Night'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Stores daily protective habit check-ins (Bible reading and prayer).
class DailyAnchors extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text().unique()(); // YYYY-MM-DD
  BoolColumn get bibleRead => boolean().withDefault(const Constant(false))();
  BoolColumn get prayed => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [HabitProfiles, CheckInLogs, DailyAnchors])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  /// Opens an AES-256 SQLCipher-encrypted SQLite database stored solely on the device.
  static Future<AppDatabase> openEncrypted(SecurityManager security) async {
    if (Platform.isAndroid) {
      open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
    }

    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'north_star_encrypted.sqlite'));
    final passphrase = await security.getOrCreateDatabaseKey();
    final escapedKey = passphrase.replaceAll("'", "''");

    final executor = NativeDatabase.createInBackground(
      file,
      isolateSetup: () async {
        if (Platform.isAndroid) {
          open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
        }
      },
      setup: (rawDb) {
        rawDb.execute("PRAGMA key = '$escapedKey';");
        rawDb.execute('PRAGMA cipher_memory_security = ON;');
      },
    );

    final db = AppDatabase(executor);
    await db._ensureDefaultProfile();
    return db;
  }

  Future<void> _ensureDefaultProfile() async {
    final existing = await select(habitProfiles).get();
    if (existing.isEmpty) {
      await into(habitProfiles).insert(
        HabitProfilesCompanion.insert(
          alias: const Value('North Star'),
          cumulativeCleanDays: const Value(0),
          currentStreakDays: const Value(0),
          scopeAcknowledged: const Value(false),
        ),
      );
    }
  }

  Stream<HabitProfile> watchPrimaryProfile() {
    return (select(habitProfiles)..limit(1)).watchSingle();
  }

  Future<HabitProfile> getPrimaryProfile() {
    return (select(habitProfiles)..limit(1)).getSingle();
  }

  Future<void> completeOnboarding({required String alias}) async {
    final profile = await getPrimaryProfile();
    await (update(habitProfiles)..where((t) => t.id.equals(profile.id))).write(
      HabitProfilesCompanion(
        alias: Value(alias),
        scopeAcknowledged: const Value(true),
      ),
    );
  }

  Future<void> updateAlias(String alias) async {
    final profile = await getPrimaryProfile();
    await (update(habitProfiles)..where((t) => t.id.equals(profile.id))).write(
      HabitProfilesCompanion(alias: Value(alias)),
    );
  }

  Stream<List<CheckInLog>> watchAllLogs() {
    return (select(checkInLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<void> insertCheckIn({
    required String outcome,
    required int intensity,
    required String thought,
    required String priorActivity,
    String urgeRedirect = '',
    String musicMood = 'None',
    String musicNote = '',
    required bool readingBible,
    required bool praying,
    required String timeWindow,
  }) async {
    await transaction(() async {
      final profile = await getPrimaryProfile();
      await into(checkInLogs).insert(
        CheckInLogsCompanion.insert(
          profileId: profile.id,
          outcome: outcome,
          intensity: intensity,
          thought: thought,
          priorActivity: priorActivity,
          urgeRedirect: Value(urgeRedirect),
          musicMood: Value(musicMood),
          musicNote: Value(musicNote),
          readingBible: Value(readingBible),
          praying: Value(praying),
          timeWindow: Value(timeWindow),
        ),
      );

      final isResisted = outcome == 'resisted';
      final nextStreak = isResisted ? profile.currentStreakDays + 1 : 0;
      final nextCumulative = isResisted
          ? (profile.cumulativeCleanDays + 1).clamp(0, 480)
          : profile.cumulativeCleanDays; // Cumulative clean days preserved on a fall

      await (update(habitProfiles)..where((t) => t.id.equals(profile.id))).write(
        HabitProfilesCompanion(
          currentStreakDays: Value(nextStreak),
          cumulativeCleanDays: Value(nextCumulative),
        ),
      );
    });
  }

  Stream<DailyAnchor?> watchAnchorForDate(String dateKey) {
    return (select(dailyAnchors)..where((t) => t.dateKey.equals(dateKey)))
        .watchSingleOrNull();
  }

  Future<void> toggleDailyAnchor({
    required String dateKey,
    bool? bibleRead,
    bool? prayed,
  }) async {
    final existing = await (select(dailyAnchors)
          ..where((t) => t.dateKey.equals(dateKey)))
        .getSingleOrNull();
    if (existing == null) {
      await into(dailyAnchors).insert(
        DailyAnchorsCompanion.insert(
          dateKey: dateKey,
          bibleRead: Value(bibleRead ?? false),
          prayed: Value(prayed ?? false),
        ),
      );
    } else {
      await (update(dailyAnchors)..where((t) => t.id.equals(existing.id))).write(
        DailyAnchorsCompanion(
          bibleRead: Value(bibleRead ?? existing.bibleRead),
          prayed: Value(prayed ?? existing.prayed),
        ),
      );
    }
  }

  /// Panic wipe: erases all check-in logs and daily anchors locally while resetting streak.
  Future<void> wipeAllLogs() async {
    await transaction(() async {
      await delete(checkInLogs).go();
      await delete(dailyAnchors).go();
      final profile = await getPrimaryProfile();
      await (update(habitProfiles)..where((t) => t.id.equals(profile.id))).write(
        const HabitProfilesCompanion(
          currentStreakDays: Value(0),
          cumulativeCleanDays: Value(0),
        ),
      );
    });
  }
}
