import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/security/key_manager.dart';
import '../../data/local/app_database.dart';
import '../../domain/models/rewiring_models.dart';

/// Overridden in main.dart after opening the encrypted SQLCipher database.
final databaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('databaseProvider must be overridden at startup');
});

final securityManagerProvider = Provider<SecurityManager>((ref) {
  return SecurityManager();
});

final privacyLockedProvider = StateProvider<bool>((ref) => false);

final brainPreviewGoalProvider = StateProvider<bool>((ref) => false);

final selectedBrainRegionProvider =
    StateProvider<BrainRegionId>((ref) => BrainRegionId.reward);

String todayDateKey() {
  final now = DateTime.now();
  final y = now.year.toString().padLeft(4, '0');
  final m = now.month.toString().padLeft(2, '0');
  final d = now.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

final habitProfileProvider = StreamProvider<HabitProfile>((ref) {
  return ref.watch(databaseProvider).watchPrimaryProfile();
});

final checkInLogsProvider = StreamProvider<List<CheckInLog>>((ref) {
  return ref.watch(databaseProvider).watchAllLogs();
});

final todayAnchorProvider = StreamProvider<DailyAnchor?>((ref) {
  return ref.watch(databaseProvider).watchAnchorForDate(todayDateKey());
});

final logSnapshotsProvider = Provider<List<LogRecordSnapshot>>((ref) {
  final logs = ref.watch(checkInLogsProvider).valueOrNull ?? const [];
  return logs
      .map(
        (l) => LogRecordSnapshot(
          outcome: l.outcome,
          intensity: l.intensity,
          thought: l.thought,
          priorActivity: l.priorActivity,
          musicMood: l.musicMood,
          readingBible: l.readingBible,
          praying: l.praying,
          timeWindow: l.timeWindow,
        ),
      )
      .toList();
});

final brainHealthProvider = Provider<Map<BrainRegionId, BrainRegionMetric>>((ref) {
  final profile = ref.watch(habitProfileProvider).valueOrNull;
  final anchor = ref.watch(todayAnchorProvider).valueOrNull;
  final logs = ref.watch(logSnapshotsProvider);
  final previewGoal = ref.watch(brainPreviewGoalProvider);

  return BrainHealthCalculator.compute(
    cleanDays: profile?.cumulativeCleanDays ?? 0,
    streakDays: profile?.currentStreakDays ?? 0,
    todayBible: anchor?.bibleRead ?? false,
    todayPrayer: anchor?.prayed ?? false,
    logs: logs,
    previewDay480Goal: previewGoal,
  );
});

final patternSummaryProvider = Provider<PatternSummary>((ref) {
  final logs = ref.watch(logSnapshotsProvider);
  return PatternSummary.analyze(logs);
});
