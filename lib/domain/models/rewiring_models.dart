/// Domain models and pure calculation engines for the 480-day (16-month) rewiring journey,
/// Brain Health Thermal Map, and local trigger pattern analytics.
library;

const int kTotalRewireDays = 480; // 1 year, 4 months

class RewiringPhase {
  const RewiringPhase({
    required this.index,
    required this.shortRange,
    required this.title,
    required this.description,
  });

  final int index;
  final String shortRange;
  final String title;
  final String description;

  static const List<RewiringPhase> all = [
    RewiringPhase(
      index: 0,
      shortRange: '1–30d',
      title: 'Phase 1 · Reset',
      description:
          'Breaking automatic loops and identifying your highest-frequency environmental and emotional triggers.',
    ),
    RewiringPhase(
      index: 1,
      shortRange: '31–90d',
      title: 'Phase 2 · Disrupt',
      description:
          'Old cue-response pathways weaken while replacement anchors (prayer, reading, pausing) become deliberate habits.',
    ),
    RewiringPhase(
      index: 2,
      shortRange: '91–240d',
      title: 'Phase 3 · Strengthen',
      description:
          'Urge intensity drops noticeably. Focus shifts to guarding against complacency during stressful or isolated evenings.',
    ),
    RewiringPhase(
      index: 3,
      shortRange: '241–480d',
      title: 'Phase 4 · Rewire',
      description:
          'Long-term neuroplastic consolidation toward the 16-month mark, where healthy responses become your new default.',
    ),
  ];

  static RewiringPhase forCleanDays(int days) {
    if (days <= 30) return all[0];
    if (days <= 90) return all[1];
    if (days <= 240) return all[2];
    return all[3];
  }
}

enum BrainRegionId { pfc, hippo, reward, amygdala }

class BrainRegionMetric {
  const BrainRegionMetric({
    required this.id,
    required this.title,
    required this.shortLabel,
    required this.heat,
    required this.description,
  });

  final BrainRegionId id;
  final String title;
  final String shortLabel;
  final int heat; // 0 (coolest/rewired) .. 100 (hottest/triggered)
  final String description;
}

class LogRecordSnapshot {
  const LogRecordSnapshot({
    required this.outcome,
    required this.intensity,
    required this.thought,
    required this.priorActivity,
    required this.musicMood,
    required this.readingBible,
    required this.praying,
    required this.timeWindow,
  });

  final String outcome; // 'resisted' | 'fall'
  final int intensity;
  final String thought;
  final String priorActivity;
  final String musicMood;
  final bool readingBible;
  final bool praying;
  final String timeWindow;
}

class BrainHealthCalculator {
  BrainHealthCalculator._();

  static Map<BrainRegionId, BrainRegionMetric> compute({
    required int cleanDays,
    required int streakDays,
    required bool todayBible,
    required bool todayPrayer,
    required List<LogRecordSnapshot> logs,
    required bool previewDay480Goal,
  }) {
    if (previewDay480Goal) {
      return const {
        BrainRegionId.pfc: BrainRegionMetric(
          id: BrainRegionId.pfc,
          title: 'Prefrontal Cortex (Self-Control)',
          shortLabel: 'Prefrontal',
          heat: 18,
          description:
              'At Day 480, executive decision pathways are strongly reinforced, making pause-and-redirect automatic.',
        ),
        BrainRegionId.reward: BrainRegionMetric(
          id: BrainRegionId.reward,
          title: 'Reward Circuit (Dopamine Reset)',
          shortLabel: 'Reward',
          heat: 22,
          description:
              'Baseline dopamine sensitivity has normalized; everyday focus and healthy routines feel rewarding again.',
        ),
        BrainRegionId.amygdala: BrainRegionMetric(
          id: BrainRegionId.amygdala,
          title: 'Amygdala (Emotional Triggers)',
          shortLabel: 'Triggers',
          heat: 25,
          description:
              'Stress and late-night restlessness no longer hijack attention into automatic craving loops.',
        ),
        BrainRegionId.hippo: BrainRegionMetric(
          id: BrainRegionId.hippo,
          title: 'Habit Memory (Protective Anchors)',
          shortLabel: 'Habit Memory',
          heat: 15,
          description:
              'Consistent Bible reading, prayer, and sleep hygiene are encoded as your default evening cues.',
        ),
      };
    }

    final total = logs.length;
    final falls = logs.where((l) => l.outcome == 'fall').toList();
    final resisted = logs.where((l) => l.outcome == 'resisted').toList();
    final recentFalls = logs.take(4).where((l) => l.outcome == 'fall').length;
    final avgIntensity = total == 0
        ? 3.0
        : logs.fold<int>(0, (sum, l) => sum + l.intensity) / total;
    final spiritualActive = (todayBible ? 1 : 0) + (todayPrayer ? 1 : 0);
    final rewireFactor = (cleanDays / kTotalRewireDays).clamp(0.0, 1.0);

    final pfcHeat = (68 - rewireFactor * 38 - resisted.length * 3 + recentFalls * 10)
        .round()
        .clamp(18, 92);
    final rewardHeat = (76 - (streakDays * 2.2).clamp(0, 35) + recentFalls * 12)
        .round()
        .clamp(20, 95);
    final amygdalaHeat =
        ((avgIntensity / 5.0) * 78 + falls.length * 3 - spiritualActive * 8)
            .round()
            .clamp(22, 95);
    final hippoHeat = (62 - spiritualActive * 18 - rewireFactor * 20)
        .round()
        .clamp(16, 88);

    return {
      BrainRegionId.pfc: BrainRegionMetric(
        id: BrainRegionId.pfc,
        title: 'Prefrontal Cortex (Self-Control)',
        shortLabel: 'Prefrontal',
        heat: pfcHeat,
        description:
            'Strengthened by $cleanDays cumulative clean days and ${resisted.length} resisted urges logged locally.',
      ),
      BrainRegionId.reward: BrainRegionMetric(
        id: BrainRegionId.reward,
        title: 'Reward Circuit (Dopamine Reset)',
        shortLabel: 'Reward',
        heat: rewardHeat,
        description: streakDays > 0
            ? 'Cooling steadily on a $streakDays-day streak. Staying off high-trigger loops lowers craving heat.'
            : 'Elevated sensitivity after a recent fall. A 90-second SOS pause helps calm the cue-craving spike.',
      ),
      BrainRegionId.amygdala: BrainRegionMetric(
        id: BrainRegionId.amygdala,
        title: 'Amygdala (Emotional Triggers)',
        shortLabel: 'Triggers',
        heat: amygdalaHeat,
        description:
            'Average logged urge intensity is ${avgIntensity.toStringAsFixed(1)}/5 across $total check-in${total == 1 ? '' : 's'}.',
      ),
      BrainRegionId.hippo: BrainRegionMetric(
        id: BrainRegionId.hippo,
        title: 'Habit Memory (Protective Anchors)',
        shortLabel: 'Habit Memory',
        heat: hippoHeat,
        description: spiritualActive == 2
            ? 'Both Bible reading and prayer are active today — strong protective memory reinforcement.'
            : spiritualActive == 1
                ? '1 of 2 spiritual anchors active today. Completing both further cools trigger vulnerability.'
                : 'No protective anchors toggled today yet. Tap Bible Reading or Prayer below to cool this region.',
      ),
    };
  }
}

class RankedCount {
  const RankedCount(this.label, this.count);
  final String label;
  final int count;
}

class PatternSummary {
  const PatternSummary({
    required this.totalLogs,
    required this.totalFalls,
    required this.primarySummaryText,
    required this.topActivities,
    required this.topMusicMoods,
    required this.withSpiritualResistPct,
    required this.withoutSpiritualResistPct,
    required this.fallsByTimeWindow,
  });

  final int totalLogs;
  final int totalFalls;
  final String primarySummaryText;
  final List<RankedCount> topActivities;
  final List<RankedCount> topMusicMoods;
  final int? withSpiritualResistPct;
  final int? withoutSpiritualResistPct;
  final Map<String, int> fallsByTimeWindow;

  static const List<String> timeWindows = [
    'Morning',
    'Afternoon',
    'Evening',
    'Late Night',
  ];

  static PatternSummary analyze(List<LogRecordSnapshot> logs) {
    final falls = logs.where((l) => l.outcome == 'fall').toList();

    List<RankedCount> rankBy(String Function(LogRecordSnapshot) selector) {
      final counts = <String, int>{};
      for (final item in falls) {
        final key = selector(item).trim().isEmpty ? 'Unspecified' : selector(item).trim();
        counts[key] = (counts[key] ?? 0) + 1;
      }
      final list = counts.entries.map((e) => RankedCount(e.key, e.value)).toList()
        ..sort((a, b) => b.count.compareTo(a.count));
      return list;
    }

    final topActivities = rankBy((l) => l.priorActivity);
    final topMusic = rankBy((l) => l.musicMood);
    final topTimes = rankBy((l) => l.timeWindow);

    final primaryText = falls.isEmpty
        ? 'No falls recorded yet. Keep logging urges and protective habits to build your personal pattern map.'
        : 'Most falls occurred during "${topTimes.first.label}" after "${topActivities.first.label}" '
            '(${topActivities.first.count} of ${falls.length} falls), most frequently paired with '
            '"${topMusic.first.label}" audio.';

    final withSp = logs.where((l) => l.readingBible || l.praying).toList();
    final withoutSp = logs.where((l) => !l.readingBible && !l.praying).toList();

    int? resistPct(List<LogRecordSnapshot> subset) {
      if (subset.isEmpty) return null;
      final res = subset.where((l) => l.outcome == 'resisted').length;
      return ((res / subset.length) * 100).round();
    }

    final byWindow = <String, int>{
      for (final w in timeWindows)
        w: falls.where((f) => f.timeWindow == w).length,
    };

    return PatternSummary(
      totalLogs: logs.length,
      totalFalls: falls.length,
      primarySummaryText: primaryText,
      topActivities: topActivities,
      topMusicMoods: topMusic,
      withSpiritualResistPct: resistPct(withSp),
      withoutSpiritualResistPct: resistPct(withoutSp),
      fallsByTimeWindow: byWindow,
    );
  }
}
