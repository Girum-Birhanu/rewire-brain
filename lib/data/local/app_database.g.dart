// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HabitProfilesTable extends HabitProfiles
    with TableInfo<$HabitProfilesTable, HabitProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _aliasMeta = const VerificationMeta('alias');
  @override
  late final GeneratedColumn<String> alias = GeneratedColumn<String>(
      'alias', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('North Star'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _cumulativeCleanDaysMeta =
      const VerificationMeta('cumulativeCleanDays');
  @override
  late final GeneratedColumn<int> cumulativeCleanDays = GeneratedColumn<int>(
      'cumulative_clean_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _currentStreakDaysMeta =
      const VerificationMeta('currentStreakDays');
  @override
  late final GeneratedColumn<int> currentStreakDays = GeneratedColumn<int>(
      'current_streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _scopeAcknowledgedMeta =
      const VerificationMeta('scopeAcknowledged');
  @override
  late final GeneratedColumn<bool> scopeAcknowledged = GeneratedColumn<bool>(
      'scope_acknowledged', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("scope_acknowledged" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _biometricLockEnabledMeta =
      const VerificationMeta('biometricLockEnabled');
  @override
  late final GeneratedColumn<bool> biometricLockEnabled = GeneratedColumn<bool>(
      'biometric_lock_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("biometric_lock_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        alias,
        startDate,
        cumulativeCleanDays,
        currentStreakDays,
        scopeAcknowledged,
        biometricLockEnabled
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<HabitProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('alias')) {
      context.handle(
          _aliasMeta, alias.isAcceptableOrUnknown(data['alias']!, _aliasMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    }
    if (data.containsKey('cumulative_clean_days')) {
      context.handle(
          _cumulativeCleanDaysMeta,
          cumulativeCleanDays.isAcceptableOrUnknown(
              data['cumulative_clean_days']!, _cumulativeCleanDaysMeta));
    }
    if (data.containsKey('current_streak_days')) {
      context.handle(
          _currentStreakDaysMeta,
          currentStreakDays.isAcceptableOrUnknown(
              data['current_streak_days']!, _currentStreakDaysMeta));
    }
    if (data.containsKey('scope_acknowledged')) {
      context.handle(
          _scopeAcknowledgedMeta,
          scopeAcknowledged.isAcceptableOrUnknown(
              data['scope_acknowledged']!, _scopeAcknowledgedMeta));
    }
    if (data.containsKey('biometric_lock_enabled')) {
      context.handle(
          _biometricLockEnabledMeta,
          biometricLockEnabled.isAcceptableOrUnknown(
              data['biometric_lock_enabled']!, _biometricLockEnabledMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      alias: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}alias'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      cumulativeCleanDays: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}cumulative_clean_days'])!,
      currentStreakDays: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}current_streak_days'])!,
      scopeAcknowledged: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}scope_acknowledged'])!,
      biometricLockEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}biometric_lock_enabled'])!,
    );
  }

  @override
  $HabitProfilesTable createAlias(String alias) {
    return $HabitProfilesTable(attachedDatabase, alias);
  }
}

class HabitProfile extends DataClass implements Insertable<HabitProfile> {
  final int id;
  final String alias;
  final DateTime startDate;
  final int cumulativeCleanDays;
  final int currentStreakDays;
  final bool scopeAcknowledged;
  final bool biometricLockEnabled;
  const HabitProfile(
      {required this.id,
      required this.alias,
      required this.startDate,
      required this.cumulativeCleanDays,
      required this.currentStreakDays,
      required this.scopeAcknowledged,
      required this.biometricLockEnabled});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['alias'] = Variable<String>(alias);
    map['start_date'] = Variable<DateTime>(startDate);
    map['cumulative_clean_days'] = Variable<int>(cumulativeCleanDays);
    map['current_streak_days'] = Variable<int>(currentStreakDays);
    map['scope_acknowledged'] = Variable<bool>(scopeAcknowledged);
    map['biometric_lock_enabled'] = Variable<bool>(biometricLockEnabled);
    return map;
  }

  HabitProfilesCompanion toCompanion(bool nullToAbsent) {
    return HabitProfilesCompanion(
      id: Value(id),
      alias: Value(alias),
      startDate: Value(startDate),
      cumulativeCleanDays: Value(cumulativeCleanDays),
      currentStreakDays: Value(currentStreakDays),
      scopeAcknowledged: Value(scopeAcknowledged),
      biometricLockEnabled: Value(biometricLockEnabled),
    );
  }

  factory HabitProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitProfile(
      id: serializer.fromJson<int>(json['id']),
      alias: serializer.fromJson<String>(json['alias']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      cumulativeCleanDays:
          serializer.fromJson<int>(json['cumulativeCleanDays']),
      currentStreakDays: serializer.fromJson<int>(json['currentStreakDays']),
      scopeAcknowledged: serializer.fromJson<bool>(json['scopeAcknowledged']),
      biometricLockEnabled:
          serializer.fromJson<bool>(json['biometricLockEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'alias': serializer.toJson<String>(alias),
      'startDate': serializer.toJson<DateTime>(startDate),
      'cumulativeCleanDays': serializer.toJson<int>(cumulativeCleanDays),
      'currentStreakDays': serializer.toJson<int>(currentStreakDays),
      'scopeAcknowledged': serializer.toJson<bool>(scopeAcknowledged),
      'biometricLockEnabled': serializer.toJson<bool>(biometricLockEnabled),
    };
  }

  HabitProfile copyWith(
          {int? id,
          String? alias,
          DateTime? startDate,
          int? cumulativeCleanDays,
          int? currentStreakDays,
          bool? scopeAcknowledged,
          bool? biometricLockEnabled}) =>
      HabitProfile(
        id: id ?? this.id,
        alias: alias ?? this.alias,
        startDate: startDate ?? this.startDate,
        cumulativeCleanDays: cumulativeCleanDays ?? this.cumulativeCleanDays,
        currentStreakDays: currentStreakDays ?? this.currentStreakDays,
        scopeAcknowledged: scopeAcknowledged ?? this.scopeAcknowledged,
        biometricLockEnabled: biometricLockEnabled ?? this.biometricLockEnabled,
      );
  HabitProfile copyWithCompanion(HabitProfilesCompanion data) {
    return HabitProfile(
      id: data.id.present ? data.id.value : this.id,
      alias: data.alias.present ? data.alias.value : this.alias,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      cumulativeCleanDays: data.cumulativeCleanDays.present
          ? data.cumulativeCleanDays.value
          : this.cumulativeCleanDays,
      currentStreakDays: data.currentStreakDays.present
          ? data.currentStreakDays.value
          : this.currentStreakDays,
      scopeAcknowledged: data.scopeAcknowledged.present
          ? data.scopeAcknowledged.value
          : this.scopeAcknowledged,
      biometricLockEnabled: data.biometricLockEnabled.present
          ? data.biometricLockEnabled.value
          : this.biometricLockEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitProfile(')
          ..write('id: $id, ')
          ..write('alias: $alias, ')
          ..write('startDate: $startDate, ')
          ..write('cumulativeCleanDays: $cumulativeCleanDays, ')
          ..write('currentStreakDays: $currentStreakDays, ')
          ..write('scopeAcknowledged: $scopeAcknowledged, ')
          ..write('biometricLockEnabled: $biometricLockEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, alias, startDate, cumulativeCleanDays,
      currentStreakDays, scopeAcknowledged, biometricLockEnabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitProfile &&
          other.id == this.id &&
          other.alias == this.alias &&
          other.startDate == this.startDate &&
          other.cumulativeCleanDays == this.cumulativeCleanDays &&
          other.currentStreakDays == this.currentStreakDays &&
          other.scopeAcknowledged == this.scopeAcknowledged &&
          other.biometricLockEnabled == this.biometricLockEnabled);
}

class HabitProfilesCompanion extends UpdateCompanion<HabitProfile> {
  final Value<int> id;
  final Value<String> alias;
  final Value<DateTime> startDate;
  final Value<int> cumulativeCleanDays;
  final Value<int> currentStreakDays;
  final Value<bool> scopeAcknowledged;
  final Value<bool> biometricLockEnabled;
  const HabitProfilesCompanion({
    this.id = const Value.absent(),
    this.alias = const Value.absent(),
    this.startDate = const Value.absent(),
    this.cumulativeCleanDays = const Value.absent(),
    this.currentStreakDays = const Value.absent(),
    this.scopeAcknowledged = const Value.absent(),
    this.biometricLockEnabled = const Value.absent(),
  });
  HabitProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.alias = const Value.absent(),
    this.startDate = const Value.absent(),
    this.cumulativeCleanDays = const Value.absent(),
    this.currentStreakDays = const Value.absent(),
    this.scopeAcknowledged = const Value.absent(),
    this.biometricLockEnabled = const Value.absent(),
  });
  static Insertable<HabitProfile> custom({
    Expression<int>? id,
    Expression<String>? alias,
    Expression<DateTime>? startDate,
    Expression<int>? cumulativeCleanDays,
    Expression<int>? currentStreakDays,
    Expression<bool>? scopeAcknowledged,
    Expression<bool>? biometricLockEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (alias != null) 'alias': alias,
      if (startDate != null) 'start_date': startDate,
      if (cumulativeCleanDays != null)
        'cumulative_clean_days': cumulativeCleanDays,
      if (currentStreakDays != null) 'current_streak_days': currentStreakDays,
      if (scopeAcknowledged != null) 'scope_acknowledged': scopeAcknowledged,
      if (biometricLockEnabled != null)
        'biometric_lock_enabled': biometricLockEnabled,
    });
  }

  HabitProfilesCompanion copyWith(
      {Value<int>? id,
      Value<String>? alias,
      Value<DateTime>? startDate,
      Value<int>? cumulativeCleanDays,
      Value<int>? currentStreakDays,
      Value<bool>? scopeAcknowledged,
      Value<bool>? biometricLockEnabled}) {
    return HabitProfilesCompanion(
      id: id ?? this.id,
      alias: alias ?? this.alias,
      startDate: startDate ?? this.startDate,
      cumulativeCleanDays: cumulativeCleanDays ?? this.cumulativeCleanDays,
      currentStreakDays: currentStreakDays ?? this.currentStreakDays,
      scopeAcknowledged: scopeAcknowledged ?? this.scopeAcknowledged,
      biometricLockEnabled: biometricLockEnabled ?? this.biometricLockEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (alias.present) {
      map['alias'] = Variable<String>(alias.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (cumulativeCleanDays.present) {
      map['cumulative_clean_days'] = Variable<int>(cumulativeCleanDays.value);
    }
    if (currentStreakDays.present) {
      map['current_streak_days'] = Variable<int>(currentStreakDays.value);
    }
    if (scopeAcknowledged.present) {
      map['scope_acknowledged'] = Variable<bool>(scopeAcknowledged.value);
    }
    if (biometricLockEnabled.present) {
      map['biometric_lock_enabled'] =
          Variable<bool>(biometricLockEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitProfilesCompanion(')
          ..write('id: $id, ')
          ..write('alias: $alias, ')
          ..write('startDate: $startDate, ')
          ..write('cumulativeCleanDays: $cumulativeCleanDays, ')
          ..write('currentStreakDays: $currentStreakDays, ')
          ..write('scopeAcknowledged: $scopeAcknowledged, ')
          ..write('biometricLockEnabled: $biometricLockEnabled')
          ..write(')'))
        .toString();
  }
}

class $CheckInLogsTable extends CheckInLogs
    with TableInfo<$CheckInLogsTable, CheckInLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckInLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _outcomeMeta =
      const VerificationMeta('outcome');
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
      'outcome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _intensityMeta =
      const VerificationMeta('intensity');
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
      'intensity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _thoughtMeta =
      const VerificationMeta('thought');
  @override
  late final GeneratedColumn<String> thought = GeneratedColumn<String>(
      'thought', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priorActivityMeta =
      const VerificationMeta('priorActivity');
  @override
  late final GeneratedColumn<String> priorActivity = GeneratedColumn<String>(
      'prior_activity', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _urgeRedirectMeta =
      const VerificationMeta('urgeRedirect');
  @override
  late final GeneratedColumn<String> urgeRedirect = GeneratedColumn<String>(
      'urge_redirect', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _musicMoodMeta =
      const VerificationMeta('musicMood');
  @override
  late final GeneratedColumn<String> musicMood = GeneratedColumn<String>(
      'music_mood', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('None'));
  static const VerificationMeta _musicNoteMeta =
      const VerificationMeta('musicNote');
  @override
  late final GeneratedColumn<String> musicNote = GeneratedColumn<String>(
      'music_note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _readingBibleMeta =
      const VerificationMeta('readingBible');
  @override
  late final GeneratedColumn<bool> readingBible = GeneratedColumn<bool>(
      'reading_bible', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("reading_bible" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _prayingMeta =
      const VerificationMeta('praying');
  @override
  late final GeneratedColumn<bool> praying = GeneratedColumn<bool>(
      'praying', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("praying" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _timeWindowMeta =
      const VerificationMeta('timeWindow');
  @override
  late final GeneratedColumn<String> timeWindow = GeneratedColumn<String>(
      'time_window', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Late Night'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        profileId,
        outcome,
        intensity,
        thought,
        priorActivity,
        urgeRedirect,
        musicMood,
        musicNote,
        readingBible,
        praying,
        timeWindow,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_in_logs';
  @override
  VerificationContext validateIntegrity(Insertable<CheckInLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(_outcomeMeta,
          outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta));
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(_intensityMeta,
          intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta));
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('thought')) {
      context.handle(_thoughtMeta,
          thought.isAcceptableOrUnknown(data['thought']!, _thoughtMeta));
    } else if (isInserting) {
      context.missing(_thoughtMeta);
    }
    if (data.containsKey('prior_activity')) {
      context.handle(
          _priorActivityMeta,
          priorActivity.isAcceptableOrUnknown(
              data['prior_activity']!, _priorActivityMeta));
    } else if (isInserting) {
      context.missing(_priorActivityMeta);
    }
    if (data.containsKey('urge_redirect')) {
      context.handle(
          _urgeRedirectMeta,
          urgeRedirect.isAcceptableOrUnknown(
              data['urge_redirect']!, _urgeRedirectMeta));
    }
    if (data.containsKey('music_mood')) {
      context.handle(_musicMoodMeta,
          musicMood.isAcceptableOrUnknown(data['music_mood']!, _musicMoodMeta));
    }
    if (data.containsKey('music_note')) {
      context.handle(_musicNoteMeta,
          musicNote.isAcceptableOrUnknown(data['music_note']!, _musicNoteMeta));
    }
    if (data.containsKey('reading_bible')) {
      context.handle(
          _readingBibleMeta,
          readingBible.isAcceptableOrUnknown(
              data['reading_bible']!, _readingBibleMeta));
    }
    if (data.containsKey('praying')) {
      context.handle(_prayingMeta,
          praying.isAcceptableOrUnknown(data['praying']!, _prayingMeta));
    }
    if (data.containsKey('time_window')) {
      context.handle(
          _timeWindowMeta,
          timeWindow.isAcceptableOrUnknown(
              data['time_window']!, _timeWindowMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CheckInLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckInLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}profile_id'])!,
      outcome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}outcome'])!,
      intensity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}intensity'])!,
      thought: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thought'])!,
      priorActivity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prior_activity'])!,
      urgeRedirect: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}urge_redirect'])!,
      musicMood: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}music_mood'])!,
      musicNote: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}music_note'])!,
      readingBible: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}reading_bible'])!,
      praying: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}praying'])!,
      timeWindow: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_window'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $CheckInLogsTable createAlias(String alias) {
    return $CheckInLogsTable(attachedDatabase, alias);
  }
}

class CheckInLog extends DataClass implements Insertable<CheckInLog> {
  final int id;
  final int profileId;
  final String outcome;
  final int intensity;
  final String thought;
  final String priorActivity;
  final String urgeRedirect;
  final String musicMood;
  final String musicNote;
  final bool readingBible;
  final bool praying;
  final String timeWindow;
  final DateTime createdAt;
  const CheckInLog(
      {required this.id,
      required this.profileId,
      required this.outcome,
      required this.intensity,
      required this.thought,
      required this.priorActivity,
      required this.urgeRedirect,
      required this.musicMood,
      required this.musicNote,
      required this.readingBible,
      required this.praying,
      required this.timeWindow,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['outcome'] = Variable<String>(outcome);
    map['intensity'] = Variable<int>(intensity);
    map['thought'] = Variable<String>(thought);
    map['prior_activity'] = Variable<String>(priorActivity);
    map['urge_redirect'] = Variable<String>(urgeRedirect);
    map['music_mood'] = Variable<String>(musicMood);
    map['music_note'] = Variable<String>(musicNote);
    map['reading_bible'] = Variable<bool>(readingBible);
    map['praying'] = Variable<bool>(praying);
    map['time_window'] = Variable<String>(timeWindow);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CheckInLogsCompanion toCompanion(bool nullToAbsent) {
    return CheckInLogsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      outcome: Value(outcome),
      intensity: Value(intensity),
      thought: Value(thought),
      priorActivity: Value(priorActivity),
      urgeRedirect: Value(urgeRedirect),
      musicMood: Value(musicMood),
      musicNote: Value(musicNote),
      readingBible: Value(readingBible),
      praying: Value(praying),
      timeWindow: Value(timeWindow),
      createdAt: Value(createdAt),
    );
  }

  factory CheckInLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckInLog(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      outcome: serializer.fromJson<String>(json['outcome']),
      intensity: serializer.fromJson<int>(json['intensity']),
      thought: serializer.fromJson<String>(json['thought']),
      priorActivity: serializer.fromJson<String>(json['priorActivity']),
      urgeRedirect: serializer.fromJson<String>(json['urgeRedirect']),
      musicMood: serializer.fromJson<String>(json['musicMood']),
      musicNote: serializer.fromJson<String>(json['musicNote']),
      readingBible: serializer.fromJson<bool>(json['readingBible']),
      praying: serializer.fromJson<bool>(json['praying']),
      timeWindow: serializer.fromJson<String>(json['timeWindow']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'outcome': serializer.toJson<String>(outcome),
      'intensity': serializer.toJson<int>(intensity),
      'thought': serializer.toJson<String>(thought),
      'priorActivity': serializer.toJson<String>(priorActivity),
      'urgeRedirect': serializer.toJson<String>(urgeRedirect),
      'musicMood': serializer.toJson<String>(musicMood),
      'musicNote': serializer.toJson<String>(musicNote),
      'readingBible': serializer.toJson<bool>(readingBible),
      'praying': serializer.toJson<bool>(praying),
      'timeWindow': serializer.toJson<String>(timeWindow),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CheckInLog copyWith(
          {int? id,
          int? profileId,
          String? outcome,
          int? intensity,
          String? thought,
          String? priorActivity,
          String? urgeRedirect,
          String? musicMood,
          String? musicNote,
          bool? readingBible,
          bool? praying,
          String? timeWindow,
          DateTime? createdAt}) =>
      CheckInLog(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        outcome: outcome ?? this.outcome,
        intensity: intensity ?? this.intensity,
        thought: thought ?? this.thought,
        priorActivity: priorActivity ?? this.priorActivity,
        urgeRedirect: urgeRedirect ?? this.urgeRedirect,
        musicMood: musicMood ?? this.musicMood,
        musicNote: musicNote ?? this.musicNote,
        readingBible: readingBible ?? this.readingBible,
        praying: praying ?? this.praying,
        timeWindow: timeWindow ?? this.timeWindow,
        createdAt: createdAt ?? this.createdAt,
      );
  CheckInLog copyWithCompanion(CheckInLogsCompanion data) {
    return CheckInLog(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      thought: data.thought.present ? data.thought.value : this.thought,
      priorActivity: data.priorActivity.present
          ? data.priorActivity.value
          : this.priorActivity,
      urgeRedirect: data.urgeRedirect.present
          ? data.urgeRedirect.value
          : this.urgeRedirect,
      musicMood: data.musicMood.present ? data.musicMood.value : this.musicMood,
      musicNote: data.musicNote.present ? data.musicNote.value : this.musicNote,
      readingBible: data.readingBible.present
          ? data.readingBible.value
          : this.readingBible,
      praying: data.praying.present ? data.praying.value : this.praying,
      timeWindow:
          data.timeWindow.present ? data.timeWindow.value : this.timeWindow,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckInLog(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('outcome: $outcome, ')
          ..write('intensity: $intensity, ')
          ..write('thought: $thought, ')
          ..write('priorActivity: $priorActivity, ')
          ..write('urgeRedirect: $urgeRedirect, ')
          ..write('musicMood: $musicMood, ')
          ..write('musicNote: $musicNote, ')
          ..write('readingBible: $readingBible, ')
          ..write('praying: $praying, ')
          ..write('timeWindow: $timeWindow, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      profileId,
      outcome,
      intensity,
      thought,
      priorActivity,
      urgeRedirect,
      musicMood,
      musicNote,
      readingBible,
      praying,
      timeWindow,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckInLog &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.outcome == this.outcome &&
          other.intensity == this.intensity &&
          other.thought == this.thought &&
          other.priorActivity == this.priorActivity &&
          other.urgeRedirect == this.urgeRedirect &&
          other.musicMood == this.musicMood &&
          other.musicNote == this.musicNote &&
          other.readingBible == this.readingBible &&
          other.praying == this.praying &&
          other.timeWindow == this.timeWindow &&
          other.createdAt == this.createdAt);
}

class CheckInLogsCompanion extends UpdateCompanion<CheckInLog> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<String> outcome;
  final Value<int> intensity;
  final Value<String> thought;
  final Value<String> priorActivity;
  final Value<String> urgeRedirect;
  final Value<String> musicMood;
  final Value<String> musicNote;
  final Value<bool> readingBible;
  final Value<bool> praying;
  final Value<String> timeWindow;
  final Value<DateTime> createdAt;
  const CheckInLogsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.outcome = const Value.absent(),
    this.intensity = const Value.absent(),
    this.thought = const Value.absent(),
    this.priorActivity = const Value.absent(),
    this.urgeRedirect = const Value.absent(),
    this.musicMood = const Value.absent(),
    this.musicNote = const Value.absent(),
    this.readingBible = const Value.absent(),
    this.praying = const Value.absent(),
    this.timeWindow = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CheckInLogsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required String outcome,
    required int intensity,
    required String thought,
    required String priorActivity,
    this.urgeRedirect = const Value.absent(),
    this.musicMood = const Value.absent(),
    this.musicNote = const Value.absent(),
    this.readingBible = const Value.absent(),
    this.praying = const Value.absent(),
    this.timeWindow = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : profileId = Value(profileId),
        outcome = Value(outcome),
        intensity = Value(intensity),
        thought = Value(thought),
        priorActivity = Value(priorActivity);
  static Insertable<CheckInLog> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<String>? outcome,
    Expression<int>? intensity,
    Expression<String>? thought,
    Expression<String>? priorActivity,
    Expression<String>? urgeRedirect,
    Expression<String>? musicMood,
    Expression<String>? musicNote,
    Expression<bool>? readingBible,
    Expression<bool>? praying,
    Expression<String>? timeWindow,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (outcome != null) 'outcome': outcome,
      if (intensity != null) 'intensity': intensity,
      if (thought != null) 'thought': thought,
      if (priorActivity != null) 'prior_activity': priorActivity,
      if (urgeRedirect != null) 'urge_redirect': urgeRedirect,
      if (musicMood != null) 'music_mood': musicMood,
      if (musicNote != null) 'music_note': musicNote,
      if (readingBible != null) 'reading_bible': readingBible,
      if (praying != null) 'praying': praying,
      if (timeWindow != null) 'time_window': timeWindow,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CheckInLogsCompanion copyWith(
      {Value<int>? id,
      Value<int>? profileId,
      Value<String>? outcome,
      Value<int>? intensity,
      Value<String>? thought,
      Value<String>? priorActivity,
      Value<String>? urgeRedirect,
      Value<String>? musicMood,
      Value<String>? musicNote,
      Value<bool>? readingBible,
      Value<bool>? praying,
      Value<String>? timeWindow,
      Value<DateTime>? createdAt}) {
    return CheckInLogsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      outcome: outcome ?? this.outcome,
      intensity: intensity ?? this.intensity,
      thought: thought ?? this.thought,
      priorActivity: priorActivity ?? this.priorActivity,
      urgeRedirect: urgeRedirect ?? this.urgeRedirect,
      musicMood: musicMood ?? this.musicMood,
      musicNote: musicNote ?? this.musicNote,
      readingBible: readingBible ?? this.readingBible,
      praying: praying ?? this.praying,
      timeWindow: timeWindow ?? this.timeWindow,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (thought.present) {
      map['thought'] = Variable<String>(thought.value);
    }
    if (priorActivity.present) {
      map['prior_activity'] = Variable<String>(priorActivity.value);
    }
    if (urgeRedirect.present) {
      map['urge_redirect'] = Variable<String>(urgeRedirect.value);
    }
    if (musicMood.present) {
      map['music_mood'] = Variable<String>(musicMood.value);
    }
    if (musicNote.present) {
      map['music_note'] = Variable<String>(musicNote.value);
    }
    if (readingBible.present) {
      map['reading_bible'] = Variable<bool>(readingBible.value);
    }
    if (praying.present) {
      map['praying'] = Variable<bool>(praying.value);
    }
    if (timeWindow.present) {
      map['time_window'] = Variable<String>(timeWindow.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckInLogsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('outcome: $outcome, ')
          ..write('intensity: $intensity, ')
          ..write('thought: $thought, ')
          ..write('priorActivity: $priorActivity, ')
          ..write('urgeRedirect: $urgeRedirect, ')
          ..write('musicMood: $musicMood, ')
          ..write('musicNote: $musicNote, ')
          ..write('readingBible: $readingBible, ')
          ..write('praying: $praying, ')
          ..write('timeWindow: $timeWindow, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DailyAnchorsTable extends DailyAnchors
    with TableInfo<$DailyAnchorsTable, DailyAnchor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyAnchorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _bibleReadMeta =
      const VerificationMeta('bibleRead');
  @override
  late final GeneratedColumn<bool> bibleRead = GeneratedColumn<bool>(
      'bible_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("bible_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _prayedMeta = const VerificationMeta('prayed');
  @override
  late final GeneratedColumn<bool> prayed = GeneratedColumn<bool>(
      'prayed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("prayed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, dateKey, bibleRead, prayed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_anchors';
  @override
  VerificationContext validateIntegrity(Insertable<DailyAnchor> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('bible_read')) {
      context.handle(_bibleReadMeta,
          bibleRead.isAcceptableOrUnknown(data['bible_read']!, _bibleReadMeta));
    }
    if (data.containsKey('prayed')) {
      context.handle(_prayedMeta,
          prayed.isAcceptableOrUnknown(data['prayed']!, _prayedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyAnchor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyAnchor(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      bibleRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}bible_read'])!,
      prayed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}prayed'])!,
    );
  }

  @override
  $DailyAnchorsTable createAlias(String alias) {
    return $DailyAnchorsTable(attachedDatabase, alias);
  }
}

class DailyAnchor extends DataClass implements Insertable<DailyAnchor> {
  final int id;
  final String dateKey;
  final bool bibleRead;
  final bool prayed;
  const DailyAnchor(
      {required this.id,
      required this.dateKey,
      required this.bibleRead,
      required this.prayed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['bible_read'] = Variable<bool>(bibleRead);
    map['prayed'] = Variable<bool>(prayed);
    return map;
  }

  DailyAnchorsCompanion toCompanion(bool nullToAbsent) {
    return DailyAnchorsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      bibleRead: Value(bibleRead),
      prayed: Value(prayed),
    );
  }

  factory DailyAnchor.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyAnchor(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      bibleRead: serializer.fromJson<bool>(json['bibleRead']),
      prayed: serializer.fromJson<bool>(json['prayed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'bibleRead': serializer.toJson<bool>(bibleRead),
      'prayed': serializer.toJson<bool>(prayed),
    };
  }

  DailyAnchor copyWith(
          {int? id, String? dateKey, bool? bibleRead, bool? prayed}) =>
      DailyAnchor(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        bibleRead: bibleRead ?? this.bibleRead,
        prayed: prayed ?? this.prayed,
      );
  DailyAnchor copyWithCompanion(DailyAnchorsCompanion data) {
    return DailyAnchor(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      bibleRead: data.bibleRead.present ? data.bibleRead.value : this.bibleRead,
      prayed: data.prayed.present ? data.prayed.value : this.prayed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyAnchor(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('bibleRead: $bibleRead, ')
          ..write('prayed: $prayed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dateKey, bibleRead, prayed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyAnchor &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.bibleRead == this.bibleRead &&
          other.prayed == this.prayed);
}

class DailyAnchorsCompanion extends UpdateCompanion<DailyAnchor> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<bool> bibleRead;
  final Value<bool> prayed;
  const DailyAnchorsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.bibleRead = const Value.absent(),
    this.prayed = const Value.absent(),
  });
  DailyAnchorsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    this.bibleRead = const Value.absent(),
    this.prayed = const Value.absent(),
  }) : dateKey = Value(dateKey);
  static Insertable<DailyAnchor> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<bool>? bibleRead,
    Expression<bool>? prayed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (bibleRead != null) 'bible_read': bibleRead,
      if (prayed != null) 'prayed': prayed,
    });
  }

  DailyAnchorsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<bool>? bibleRead,
      Value<bool>? prayed}) {
    return DailyAnchorsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      bibleRead: bibleRead ?? this.bibleRead,
      prayed: prayed ?? this.prayed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (bibleRead.present) {
      map['bible_read'] = Variable<bool>(bibleRead.value);
    }
    if (prayed.present) {
      map['prayed'] = Variable<bool>(prayed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyAnchorsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('bibleRead: $bibleRead, ')
          ..write('prayed: $prayed')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HabitProfilesTable habitProfiles = $HabitProfilesTable(this);
  late final $CheckInLogsTable checkInLogs = $CheckInLogsTable(this);
  late final $DailyAnchorsTable dailyAnchors = $DailyAnchorsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [habitProfiles, checkInLogs, dailyAnchors];
}

typedef $$HabitProfilesTableCreateCompanionBuilder = HabitProfilesCompanion
    Function({
  Value<int> id,
  Value<String> alias,
  Value<DateTime> startDate,
  Value<int> cumulativeCleanDays,
  Value<int> currentStreakDays,
  Value<bool> scopeAcknowledged,
  Value<bool> biometricLockEnabled,
});
typedef $$HabitProfilesTableUpdateCompanionBuilder = HabitProfilesCompanion
    Function({
  Value<int> id,
  Value<String> alias,
  Value<DateTime> startDate,
  Value<int> cumulativeCleanDays,
  Value<int> currentStreakDays,
  Value<bool> scopeAcknowledged,
  Value<bool> biometricLockEnabled,
});

class $$HabitProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $HabitProfilesTable> {
  $$HabitProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alias => $composableBuilder(
      column: $table.alias, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cumulativeCleanDays => $composableBuilder(
      column: $table.cumulativeCleanDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get scopeAcknowledged => $composableBuilder(
      column: $table.scopeAcknowledged,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get biometricLockEnabled => $composableBuilder(
      column: $table.biometricLockEnabled,
      builder: (column) => ColumnFilters(column));
}

class $$HabitProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitProfilesTable> {
  $$HabitProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alias => $composableBuilder(
      column: $table.alias, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cumulativeCleanDays => $composableBuilder(
      column: $table.cumulativeCleanDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get scopeAcknowledged => $composableBuilder(
      column: $table.scopeAcknowledged,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get biometricLockEnabled => $composableBuilder(
      column: $table.biometricLockEnabled,
      builder: (column) => ColumnOrderings(column));
}

class $$HabitProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitProfilesTable> {
  $$HabitProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get alias =>
      $composableBuilder(column: $table.alias, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get cumulativeCleanDays => $composableBuilder(
      column: $table.cumulativeCleanDays, builder: (column) => column);

  GeneratedColumn<int> get currentStreakDays => $composableBuilder(
      column: $table.currentStreakDays, builder: (column) => column);

  GeneratedColumn<bool> get scopeAcknowledged => $composableBuilder(
      column: $table.scopeAcknowledged, builder: (column) => column);

  GeneratedColumn<bool> get biometricLockEnabled => $composableBuilder(
      column: $table.biometricLockEnabled, builder: (column) => column);
}

class $$HabitProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HabitProfilesTable,
    HabitProfile,
    $$HabitProfilesTableFilterComposer,
    $$HabitProfilesTableOrderingComposer,
    $$HabitProfilesTableAnnotationComposer,
    $$HabitProfilesTableCreateCompanionBuilder,
    $$HabitProfilesTableUpdateCompanionBuilder,
    (
      HabitProfile,
      BaseReferences<_$AppDatabase, $HabitProfilesTable, HabitProfile>
    ),
    HabitProfile,
    PrefetchHooks Function()> {
  $$HabitProfilesTableTableManager(_$AppDatabase db, $HabitProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> alias = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<int> cumulativeCleanDays = const Value.absent(),
            Value<int> currentStreakDays = const Value.absent(),
            Value<bool> scopeAcknowledged = const Value.absent(),
            Value<bool> biometricLockEnabled = const Value.absent(),
          }) =>
              HabitProfilesCompanion(
            id: id,
            alias: alias,
            startDate: startDate,
            cumulativeCleanDays: cumulativeCleanDays,
            currentStreakDays: currentStreakDays,
            scopeAcknowledged: scopeAcknowledged,
            biometricLockEnabled: biometricLockEnabled,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> alias = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<int> cumulativeCleanDays = const Value.absent(),
            Value<int> currentStreakDays = const Value.absent(),
            Value<bool> scopeAcknowledged = const Value.absent(),
            Value<bool> biometricLockEnabled = const Value.absent(),
          }) =>
              HabitProfilesCompanion.insert(
            id: id,
            alias: alias,
            startDate: startDate,
            cumulativeCleanDays: cumulativeCleanDays,
            currentStreakDays: currentStreakDays,
            scopeAcknowledged: scopeAcknowledged,
            biometricLockEnabled: biometricLockEnabled,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HabitProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HabitProfilesTable,
    HabitProfile,
    $$HabitProfilesTableFilterComposer,
    $$HabitProfilesTableOrderingComposer,
    $$HabitProfilesTableAnnotationComposer,
    $$HabitProfilesTableCreateCompanionBuilder,
    $$HabitProfilesTableUpdateCompanionBuilder,
    (
      HabitProfile,
      BaseReferences<_$AppDatabase, $HabitProfilesTable, HabitProfile>
    ),
    HabitProfile,
    PrefetchHooks Function()>;
typedef $$CheckInLogsTableCreateCompanionBuilder = CheckInLogsCompanion
    Function({
  Value<int> id,
  required int profileId,
  required String outcome,
  required int intensity,
  required String thought,
  required String priorActivity,
  Value<String> urgeRedirect,
  Value<String> musicMood,
  Value<String> musicNote,
  Value<bool> readingBible,
  Value<bool> praying,
  Value<String> timeWindow,
  Value<DateTime> createdAt,
});
typedef $$CheckInLogsTableUpdateCompanionBuilder = CheckInLogsCompanion
    Function({
  Value<int> id,
  Value<int> profileId,
  Value<String> outcome,
  Value<int> intensity,
  Value<String> thought,
  Value<String> priorActivity,
  Value<String> urgeRedirect,
  Value<String> musicMood,
  Value<String> musicNote,
  Value<bool> readingBible,
  Value<bool> praying,
  Value<String> timeWindow,
  Value<DateTime> createdAt,
});

class $$CheckInLogsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckInLogsTable> {
  $$CheckInLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intensity => $composableBuilder(
      column: $table.intensity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get thought => $composableBuilder(
      column: $table.thought, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get priorActivity => $composableBuilder(
      column: $table.priorActivity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get urgeRedirect => $composableBuilder(
      column: $table.urgeRedirect, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get musicMood => $composableBuilder(
      column: $table.musicMood, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get musicNote => $composableBuilder(
      column: $table.musicNote, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get readingBible => $composableBuilder(
      column: $table.readingBible, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get praying => $composableBuilder(
      column: $table.praying, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeWindow => $composableBuilder(
      column: $table.timeWindow, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$CheckInLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckInLogsTable> {
  $$CheckInLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intensity => $composableBuilder(
      column: $table.intensity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get thought => $composableBuilder(
      column: $table.thought, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get priorActivity => $composableBuilder(
      column: $table.priorActivity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get urgeRedirect => $composableBuilder(
      column: $table.urgeRedirect,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get musicMood => $composableBuilder(
      column: $table.musicMood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get musicNote => $composableBuilder(
      column: $table.musicNote, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get readingBible => $composableBuilder(
      column: $table.readingBible,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get praying => $composableBuilder(
      column: $table.praying, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeWindow => $composableBuilder(
      column: $table.timeWindow, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$CheckInLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckInLogsTable> {
  $$CheckInLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get thought =>
      $composableBuilder(column: $table.thought, builder: (column) => column);

  GeneratedColumn<String> get priorActivity => $composableBuilder(
      column: $table.priorActivity, builder: (column) => column);

  GeneratedColumn<String> get urgeRedirect => $composableBuilder(
      column: $table.urgeRedirect, builder: (column) => column);

  GeneratedColumn<String> get musicMood =>
      $composableBuilder(column: $table.musicMood, builder: (column) => column);

  GeneratedColumn<String> get musicNote =>
      $composableBuilder(column: $table.musicNote, builder: (column) => column);

  GeneratedColumn<bool> get readingBible => $composableBuilder(
      column: $table.readingBible, builder: (column) => column);

  GeneratedColumn<bool> get praying =>
      $composableBuilder(column: $table.praying, builder: (column) => column);

  GeneratedColumn<String> get timeWindow => $composableBuilder(
      column: $table.timeWindow, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CheckInLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CheckInLogsTable,
    CheckInLog,
    $$CheckInLogsTableFilterComposer,
    $$CheckInLogsTableOrderingComposer,
    $$CheckInLogsTableAnnotationComposer,
    $$CheckInLogsTableCreateCompanionBuilder,
    $$CheckInLogsTableUpdateCompanionBuilder,
    (CheckInLog, BaseReferences<_$AppDatabase, $CheckInLogsTable, CheckInLog>),
    CheckInLog,
    PrefetchHooks Function()> {
  $$CheckInLogsTableTableManager(_$AppDatabase db, $CheckInLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckInLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckInLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckInLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> profileId = const Value.absent(),
            Value<String> outcome = const Value.absent(),
            Value<int> intensity = const Value.absent(),
            Value<String> thought = const Value.absent(),
            Value<String> priorActivity = const Value.absent(),
            Value<String> urgeRedirect = const Value.absent(),
            Value<String> musicMood = const Value.absent(),
            Value<String> musicNote = const Value.absent(),
            Value<bool> readingBible = const Value.absent(),
            Value<bool> praying = const Value.absent(),
            Value<String> timeWindow = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              CheckInLogsCompanion(
            id: id,
            profileId: profileId,
            outcome: outcome,
            intensity: intensity,
            thought: thought,
            priorActivity: priorActivity,
            urgeRedirect: urgeRedirect,
            musicMood: musicMood,
            musicNote: musicNote,
            readingBible: readingBible,
            praying: praying,
            timeWindow: timeWindow,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int profileId,
            required String outcome,
            required int intensity,
            required String thought,
            required String priorActivity,
            Value<String> urgeRedirect = const Value.absent(),
            Value<String> musicMood = const Value.absent(),
            Value<String> musicNote = const Value.absent(),
            Value<bool> readingBible = const Value.absent(),
            Value<bool> praying = const Value.absent(),
            Value<String> timeWindow = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              CheckInLogsCompanion.insert(
            id: id,
            profileId: profileId,
            outcome: outcome,
            intensity: intensity,
            thought: thought,
            priorActivity: priorActivity,
            urgeRedirect: urgeRedirect,
            musicMood: musicMood,
            musicNote: musicNote,
            readingBible: readingBible,
            praying: praying,
            timeWindow: timeWindow,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CheckInLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CheckInLogsTable,
    CheckInLog,
    $$CheckInLogsTableFilterComposer,
    $$CheckInLogsTableOrderingComposer,
    $$CheckInLogsTableAnnotationComposer,
    $$CheckInLogsTableCreateCompanionBuilder,
    $$CheckInLogsTableUpdateCompanionBuilder,
    (CheckInLog, BaseReferences<_$AppDatabase, $CheckInLogsTable, CheckInLog>),
    CheckInLog,
    PrefetchHooks Function()>;
typedef $$DailyAnchorsTableCreateCompanionBuilder = DailyAnchorsCompanion
    Function({
  Value<int> id,
  required String dateKey,
  Value<bool> bibleRead,
  Value<bool> prayed,
});
typedef $$DailyAnchorsTableUpdateCompanionBuilder = DailyAnchorsCompanion
    Function({
  Value<int> id,
  Value<String> dateKey,
  Value<bool> bibleRead,
  Value<bool> prayed,
});

class $$DailyAnchorsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyAnchorsTable> {
  $$DailyAnchorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get bibleRead => $composableBuilder(
      column: $table.bibleRead, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get prayed => $composableBuilder(
      column: $table.prayed, builder: (column) => ColumnFilters(column));
}

class $$DailyAnchorsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyAnchorsTable> {
  $$DailyAnchorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get bibleRead => $composableBuilder(
      column: $table.bibleRead, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get prayed => $composableBuilder(
      column: $table.prayed, builder: (column) => ColumnOrderings(column));
}

class $$DailyAnchorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyAnchorsTable> {
  $$DailyAnchorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<bool> get bibleRead =>
      $composableBuilder(column: $table.bibleRead, builder: (column) => column);

  GeneratedColumn<bool> get prayed =>
      $composableBuilder(column: $table.prayed, builder: (column) => column);
}

class $$DailyAnchorsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyAnchorsTable,
    DailyAnchor,
    $$DailyAnchorsTableFilterComposer,
    $$DailyAnchorsTableOrderingComposer,
    $$DailyAnchorsTableAnnotationComposer,
    $$DailyAnchorsTableCreateCompanionBuilder,
    $$DailyAnchorsTableUpdateCompanionBuilder,
    (
      DailyAnchor,
      BaseReferences<_$AppDatabase, $DailyAnchorsTable, DailyAnchor>
    ),
    DailyAnchor,
    PrefetchHooks Function()> {
  $$DailyAnchorsTableTableManager(_$AppDatabase db, $DailyAnchorsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyAnchorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyAnchorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyAnchorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<bool> bibleRead = const Value.absent(),
            Value<bool> prayed = const Value.absent(),
          }) =>
              DailyAnchorsCompanion(
            id: id,
            dateKey: dateKey,
            bibleRead: bibleRead,
            prayed: prayed,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            Value<bool> bibleRead = const Value.absent(),
            Value<bool> prayed = const Value.absent(),
          }) =>
              DailyAnchorsCompanion.insert(
            id: id,
            dateKey: dateKey,
            bibleRead: bibleRead,
            prayed: prayed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyAnchorsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyAnchorsTable,
    DailyAnchor,
    $$DailyAnchorsTableFilterComposer,
    $$DailyAnchorsTableOrderingComposer,
    $$DailyAnchorsTableAnnotationComposer,
    $$DailyAnchorsTableCreateCompanionBuilder,
    $$DailyAnchorsTableUpdateCompanionBuilder,
    (
      DailyAnchor,
      BaseReferences<_$AppDatabase, $DailyAnchorsTable, DailyAnchor>
    ),
    DailyAnchor,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HabitProfilesTableTableManager get habitProfiles =>
      $$HabitProfilesTableTableManager(_db, _db.habitProfiles);
  $$CheckInLogsTableTableManager get checkInLogs =>
      $$CheckInLogsTableTableManager(_db, _db.checkInLogs);
  $$DailyAnchorsTableTableManager get dailyAnchors =>
      $$DailyAnchorsTableTableManager(_db, _db.dailyAnchors);
}
