import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/rewiring_models.dart';
import '../providers/app_providers.dart';
import '../widgets/recovery_graph_widget.dart';

class PatternsScreen extends ConsumerWidget {
  const PatternsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(patternSummaryProvider);
    final snapshots = ref.watch(logSnapshotsProvider);
    final profile = ref.watch(habitProfileProvider).valueOrNull;
    final cleanDays = profile?.cumulativeCleanDays ?? 0;

    final maxWindowFalls = summary.fallsByTimeWindow.values.fold<int>(1, math.max);

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
      children: [
        // ── Header ──────────────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('My Patterns', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  Text(
                    'What\'s triggering you? Let\'s find out.',
                    style: TextStyle(fontSize: 13, color: AppColors.ink45),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: AppColors.ink06,
                border: Border.all(color: AppColors.ink14),
              ),
              child: Text(
                '${summary.totalLogs} entries\n${summary.totalFalls} setbacks',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppColors.ink70, height: 1.4),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // ── Key Insight Banner ───────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.accent.withValues(alpha: 0.2), AppColors.accent.withValues(alpha: 0.08)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  const Icon(Icons.lightbulb_outline_rounded, size: 20, color: AppColors.accent),
                  SizedBox(width: 8),
                  Text(
                    'Your Main Pattern',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.accent),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                summary.primarySummaryText,
                style: const TextStyle(fontSize: 13, height: 1.6),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ── Recovery Graph ───────────────────────────────────────────
        RecoveryGraphWidget(logs: snapshots, cleanDays: cleanDays),
        const SizedBox(height: 16),

        // ── Preceding Activities ─────────────────────────────────────
        _rankedBarCard(
          emoji: 'phone',
          title: 'What you were doing before setbacks',
          subtitle: 'These activities often lead to urges',
          rows: summary.topActivities,
          totalFalls: summary.totalFalls,
        ),
        const SizedBox(height: 16),

        // ── Music Context ─────────────────────────────────────────────
        _rankedBarCard(
          emoji: 'music',
          title: 'Music playing before setbacks',
          subtitle: 'Certain music types can trigger urges',
          rows: summary.topMusicMoods,
          totalFalls: summary.totalFalls,
        ),
        const SizedBox(height: 16),

        // ── Bible & Prayer Protection ─────────────────────────────────
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.ink03,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.ink14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  const Icon(Icons.verified_user_rounded, size: 20, color: AppColors.accent),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bible & Prayer Power', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                        Text(
                          'How much do spiritual habits protect you?',
                          style: TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _rateCard(
                      emoji: 'book',
                      label: 'With Bible or Prayer',
                      value: summary.withSpiritualResistPct != null
                          ? '${summary.withSpiritualResistPct}%'
                          : '—',
                      sublabel: 'urges resisted',
                      accented: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _rateCard(
                      emoji: 'block',
                      label: 'Without Either',
                      value: summary.withoutSpiritualResistPct != null
                          ? '${summary.withoutSpiritualResistPct}%'
                          : '—',
                      sublabel: 'urges resisted',
                      accented: false,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ── Dangerous Time Windows ─────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.ink03,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.ink14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Text('⏰', style: TextStyle(fontSize: 20)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Risky Times of Day', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                        Text('When do most setbacks happen?', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 2.6,
                children: PatternSummary.timeWindows.map((w) {
                  final count = summary.fallsByTimeWindow[w] ?? 0;
                  final heat = summary.totalFalls == 0
                      ? 15
                      : ((count / maxWindowFalls) * 90).round();
                  final col = count == 0
                      ? AppColors.thermalCool
                      : AppColors.thermalColorForHeat(heat);
                  final timeIcons = {
                    'Morning': Icons.wb_sunny_rounded,
                    'Afternoon': Icons.light_mode_rounded,
                    'Evening': Icons.wb_twilight_rounded,
                    'Late Night': Icons.nights_stay_rounded,
                  };
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: AppColors.canvas,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: count > 0 ? col.withValues(alpha: 0.6) : AppColors.ink14),
                    ),
                    child: Row(
                      children: [
                        Icon(timeIcons[w] ?? Icons.access_time_rounded, size: 18, color: col),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            w,
                            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: count > 0 ? col.withValues(alpha: 0.2) : AppColors.ink06,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '$count',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: count > 0 ? col : AppColors.ink45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ── Danger Zone: Erase ─────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE63946).withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.delete_outline_rounded, size: 22, color: Color(0xFFE63946)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Emergency: Erase everything',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Deletes all saved entries permanently.',
                      style: TextStyle(fontSize: 11, color: AppColors.ink45),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: AppColors.canvas,
                      title: const Text('Are you sure?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      content: const Text('This will permanently delete ALL your logged entries. You cannot undo this.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(false),
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE63946)),
                          onPressed: () => Navigator.of(ctx).pop(true),
                          child: const Text('Yes, erase'),
                        ),
                      ],
                    ),
                  );
                  if (confirmed == true && context.mounted) {
                    await ref.read(databaseProvider).wipeAllLogs();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('All entries erased.')),
                      );
                    }
                  }
                },
                style: TextButton.styleFrom(foregroundColor: const Color(0xFFE63946)),
                child: const Text('Erase', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rankedBarCard({
    required String emoji,
    required String title,
    required String subtitle,
    required List<RankedCount> rows,
    required int totalFalls,
  }) {
    final iconMap = {
      'phone': Icons.smartphone_rounded,
      'music': Icons.headphones_rounded,
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.ink03,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.ink14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(iconMap[emoji] ?? Icons.bar_chart_rounded, size: 20, color: AppColors.accent),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    Text(subtitle, style: TextStyle(fontSize: 11, color: AppColors.ink45)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (rows.isEmpty || totalFalls == 0)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'No setbacks logged yet — keep going!',
                style: TextStyle(fontSize: 13, color: AppColors.ink45),
              ),
            )
          else
            ...rows.take(4).map((r) {
              final frac = r.count / totalFalls;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            r.label,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                        ),
                        Text(
                          '${r.count}x (${(frac * 100).round()}%)',
                          style: TextStyle(fontSize: 12, color: AppColors.ink45),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: frac,
                        minHeight: 8,
                        backgroundColor: AppColors.ink14,
                        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _rateCard({
    required String emoji,
    required String label,
    required String value,
    required String sublabel,
    required bool accented,
  }) {
    final iconMap = {
      'book': Icons.auto_stories_rounded,
      'block': Icons.block_rounded,
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accented ? AppColors.accent12 : AppColors.canvas,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accented ? AppColors.accent : AppColors.ink14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(iconMap[emoji] ?? Icons.info_outline_rounded, size: 20, color: accented ? AppColors.accent : AppColors.ink45),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          Text(sublabel, style: TextStyle(fontSize: 10.5, color: AppColors.ink45)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, color: AppColors.ink70, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
