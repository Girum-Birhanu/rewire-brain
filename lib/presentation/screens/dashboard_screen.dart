import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/rewiring_models.dart';
import '../providers/app_providers.dart';
import '../widgets/brain_health_map_widget.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onJumpToLog,
    required this.onJumpToPatterns,
  });

  final VoidCallback onJumpToLog;
  final VoidCallback onJumpToPatterns;

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int? _selectedPhaseIdx;

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(habitProfileProvider).valueOrNull;
    final logs = ref.watch(checkInLogsProvider).valueOrNull ?? const [];
    final anchor = ref.watch(todayAnchorProvider).valueOrNull;

    final cleanDays = profile?.cumulativeCleanDays ?? 0;
    final streakDays = profile?.currentStreakDays ?? 0;
    final resistedCount = logs.where((l) => l.outcome == 'resisted').length;
    final progress = (cleanDays / kTotalRewireDays).clamp(0.0, 1.0);
    final currentPhase = RewiringPhase.forCleanDays(cleanDays);
    final displayedPhase = RewiringPhase.all[_selectedPhaseIdx ?? currentPhase.index];

    final bibleToday = anchor?.bibleRead ?? false;
    final prayerToday = anchor?.prayed ?? false;

    // Human-friendly streak message
    String streakMessage;
    if (streakDays == 0) {
      streakMessage = 'Start your streak today — you can do it!';
    } else if (streakDays == 1) {
      streakMessage = 'Great start — Day 1! Keep going!';
    } else if (streakDays < 7) {
      streakMessage = '$streakDays days strong! You\'re doing it!';
    } else if (streakDays < 30) {
      streakMessage = '$streakDays days! That\'s amazing progress!';
    } else {
      streakMessage = '$streakDays days! Incredible willpower.';
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
      children: [
        // ── Progress Hero Card ──────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.accent.withValues(alpha: 0.15), AppColors.ink03],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.timeline_rounded, size: 20, color: AppColors.accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Journey',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.ink45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Day $cleanDays of $kTotalRewireDays',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.accent20,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.accent),
                    ),
                    child: Text(
                      currentPhase.title,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.accent),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Progress ring + stats
              Row(
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CustomPaint(
                      painter: _RewireRingPainter(progress: progress),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${(progress * 100).toStringAsFixed(1)}%',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                            ),
                            Text(
                              'done',
                              style: TextStyle(fontSize: 10, color: AppColors.ink45),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _simpleStatCard(
                          icon: Icons.local_fire_department_rounded,
                          iconColor: AppColors.thermalHot,
                          label: 'Current Streak',
                          value: '$streakDays days',
                        ),
                        const SizedBox(height: 10),
                        _simpleStatCard(
                          icon: Icons.shield_rounded,
                          iconColor: AppColors.accent,
                          label: 'Urges Beaten',
                          value: '$resistedCount times',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Friendly streak message
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.canvas.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  streakMessage,
                  style: TextStyle(fontSize: 13, color: AppColors.ink70, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 14),
              // Phase tabs
              Divider(height: 1, color: AppColors.ink14),
              const SizedBox(height: 10),
              const Text(
                'Tap to explore a phase:',
                style: TextStyle(fontSize: 11),
              ),
              const SizedBox(height: 6),
              Row(
                children: RewiringPhase.all.map((p) {
                  final isSel = p.index == displayedPhase.index;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.5),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPhaseIdx = p.index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          decoration: BoxDecoration(
                            color: isSel ? AppColors.accent20 : AppColors.canvas,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isSel ? AppColors.accent : AppColors.ink14,
                            ),
                          ),
                          child: Text(
                            p.shortRange,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isSel ? AppColors.accent : AppColors.ink45,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Text(
                '${displayedPhase.title}: ${displayedPhase.description}',
                style: TextStyle(fontSize: 12, color: AppColors.ink70, height: 1.45),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ── Quick Action Buttons ─────────────────────────────────────
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.canvas,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: widget.onJumpToLog,
                icon: const Icon(Icons.edit_note_rounded, size: 20),
                label: const Text('Log Today', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: BorderSide(color: AppColors.ink14),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: widget.onJumpToPatterns,
                icon: const Icon(Icons.bar_chart_rounded, size: 20, color: AppColors.accent),
                label: const Text('My Patterns', style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // ── Brain Health Map ─────────────────────────────────────────
        const BrainHealthMapWidget(),
        const SizedBox(height: 16),

        // ── Daily Habits ─────────────────────────────────────────────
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
                  const Icon(Icons.verified_user_rounded, size: 18, color: AppColors.accent),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today\'s Protection',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'Did you do these today? Tap to mark.',
                          style: TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _anchorTile(
                      icon: Icons.menu_book_rounded,
                      title: 'Bible Reading',
                      active: bibleToday,
                      onTap: () => ref.read(databaseProvider).toggleDailyAnchor(
                            dateKey: todayDateKey(),
                            bibleRead: !bibleToday,
                          ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _anchorTile(
                      icon: Icons.self_improvement_rounded,
                      title: 'Prayer Time',
                      active: prayerToday,
                      onTap: () => ref.read(databaseProvider).toggleDailyAnchor(
                            dateKey: todayDateKey(),
                            prayed: !prayerToday,
                          ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ── Recent Entries ───────────────────────────────────────────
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Entries',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${logs.length} saved',
                    style: TextStyle(fontSize: 11, color: AppColors.ink45),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (logs.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.edit_note_rounded, size: 36, color: AppColors.ink45),
                        const SizedBox(height: 8),
                        Text(
                          'Nothing logged yet.',
                          style: TextStyle(fontSize: 13, color: AppColors.ink45),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap "Log Today" to record your first entry.',
                          style: TextStyle(fontSize: 12, color: AppColors.ink45),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...logs.take(5).map((log) {
                  final isResisted = log.outcome == 'resisted';
                  final anchors = [
                    if (log.readingBible) 'Bible',
                    if (log.praying) 'Prayer',
                  ].join('  ');
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.canvas,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isResisted ? AppColors.accent.withValues(alpha: 0.3) : AppColors.ink14,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(isResisted ? Icons.check_circle_rounded : Icons.warning_amber_rounded, size: 16, color: isResisted ? AppColors.accent : AppColors.thermalHot),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                isResisted ? 'Resisted the urge!' : 'Had a setback',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: isResisted ? AppColors.accent : AppColors.ink,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.ink06,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                log.timeWindow,
                                style: TextStyle(fontSize: 10, color: AppColors.ink45),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          log.thought,
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        if (anchors.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            anchors,
                            style: const TextStyle(fontSize: 11.5, color: AppColors.accent),
                          ),
                        ],
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _simpleStatCard({required IconData icon, required Color iconColor, required String label, required String value}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.canvas.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.ink14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 10, color: AppColors.ink45)),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _anchorTile({
    required IconData icon,
    required String title,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: active ? AppColors.accent12 : AppColors.canvas,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? AppColors.accent : AppColors.ink14,
            width: active ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 26, color: active ? AppColors.accent : AppColors.ink45),
            const SizedBox(height: 6),
            Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: active ? AppColors.ink : AppColors.ink70), textAlign: TextAlign.center),
            const SizedBox(height: 2),
            Text(
              active ? 'Completed' : 'Tap to mark',
              style: TextStyle(
                fontSize: 11,
                color: active ? AppColors.accent : AppColors.ink45,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RewireRingPainter extends CustomPainter {
  const _RewireRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 8;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.ink14
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = AppColors.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RewireRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
