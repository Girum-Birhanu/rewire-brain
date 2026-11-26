import 'package:flutter_test/flutter_test.dart';
import 'package:north_star_rewire/core/privacy/alias_guard.dart';
import 'package:north_star_rewire/domain/models/rewiring_models.dart';

void main() {
  test('AliasGuard flags explicit terms and allows neutral codenames', () {
    expect(AliasGuard.containsSensitiveTerm('porn'), isTrue);
    expect(AliasGuard.containsSensitiveTerm('NoFap Porn Tracker'), isTrue);
    expect(AliasGuard.containsSensitiveTerm('North Star'), isFalse);
    expect(AliasGuard.containsSensitiveTerm('Focus Path'), isFalse);
  });

  test('RewiringPhase maps 480-day horizon across 4 phases', () {
    expect(RewiringPhase.forCleanDays(10).index, 0);
    expect(RewiringPhase.forCleanDays(64).index, 1);
    expect(RewiringPhase.forCleanDays(150).index, 2);
    expect(RewiringPhase.forCleanDays(400).index, 3);
  });

  test('BrainHealthCalculator cools regions in Day 480 goal preview', () {
    final goal = BrainHealthCalculator.compute(
      cleanDays: 10,
      streakDays: 0,
      todayBible: false,
      todayPrayer: false,
      logs: const [],
      previewDay480Goal: true,
    );
    expect(goal[BrainRegionId.pfc]!.heat, lessThanOrEqualTo(25));
    expect(goal[BrainRegionId.reward]!.heat, lessThanOrEqualTo(25));
  });

  test('PatternSummary computes spiritual resistance rate accurately', () {
    final logs = [
      const LogRecordSnapshot(
        outcome: 'resisted',
        intensity: 3,
        thought: 'Bored',
        priorActivity: 'Phone in bed',
        musicMood: 'Worship / Calm',
        readingBible: true,
        praying: true,
        timeWindow: 'Late Night',
      ),
      const LogRecordSnapshot(
        outcome: 'fall',
        intensity: 5,
        thought: 'Stressed',
        priorActivity: 'Phone in bed',
        musicMood: 'Sad / Melancholic',
        readingBible: false,
        praying: false,
        timeWindow: 'Late Night',
      ),
    ];
    final summary = PatternSummary.analyze(logs);
    expect(summary.withSpiritualResistPct, 100);
    expect(summary.withoutSpiritualResistPct, 0);
    expect(summary.topActivities.first.label, 'Phone in bed');
  });
}
