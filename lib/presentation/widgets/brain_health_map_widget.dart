import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/rewiring_models.dart';
import '../providers/app_providers.dart';

/// Interactive vector Brain Health Temperature Heat Map.
/// Renders 4 neuroplasticity regions shaded along the thermal spectrum (Cool Blue -> High Heat Crimson).
class BrainHealthMapWidget extends ConsumerWidget {
  const BrainHealthMapWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(brainHealthProvider);
    final selectedId = ref.watch(selectedBrainRegionProvider);
    final previewGoal = ref.watch(brainPreviewGoalProvider);
    final activeMetric = metrics[selectedId] ?? metrics[BrainRegionId.reward]!;
    final activeColor = AppColors.thermalColorForHeat(activeMetric.heat);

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BRAIN HEALTH MAP',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink45,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Thermal Recovery State',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.canvas,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.ink14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _modePill(
                      label: 'Now',
                      active: !previewGoal,
                      onTap: () => ref.read(brainPreviewGoalProvider.notifier).state = false,
                    ),
                    _modePill(
                      label: 'Day 480',
                      active: previewGoal,
                      onTap: () => ref.read(brainPreviewGoalProvider.notifier).state = true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Vector Brain Canvas + Thermal Legend
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.canvas,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.ink14),
            ),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 320 / 205,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return GestureDetector(
                        onTapDown: (details) {
                          final nx = details.localPosition.dx / constraints.maxWidth;
                          final ny = details.localPosition.dy / constraints.maxHeight;
                          final tapped = _hitTestRegion(nx, ny);
                          if (tapped != null) {
                            ref.read(selectedBrainRegionProvider.notifier).state = tapped;
                          }
                        },
                        child: CustomPaint(
                          size: Size(constraints.maxWidth, constraints.maxHeight),
                          painter: _BrainThermalPainter(
                            metrics: metrics,
                            selectedRegion: selectedId,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                // Region quick-select chips for effortless touch accessibility
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: BrainRegionId.values.map((id) {
                    final m = metrics[id]!;
                    final col = AppColors.thermalColorForHeat(m.heat);
                    final isSel = id == selectedId;
                    return GestureDetector(
                      onTap: () => ref.read(selectedBrainRegionProvider.notifier).state = id,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isSel ? col.withValues(alpha: 0.22) : AppColors.ink03,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: isSel ? col : AppColors.ink14,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(color: col, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              m.shortLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: isSel ? FontWeight.w600 : FontWeight.w500,
                                color: AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                Divider(height: 1, color: AppColors.ink14),
                const SizedBox(height: 8),
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.thermalCool,
                        AppColors.thermalCalm,
                        AppColors.thermalWarm,
                        AppColors.thermalHot,
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Cool · Rewired', style: TextStyle(fontSize: 10, color: AppColors.ink45)),
                    Text('Balanced', style: TextStyle(fontSize: 10, color: AppColors.ink45)),
                    Text('Warm', style: TextStyle(fontSize: 10, color: AppColors.ink45)),
                    Text('Hot · Triggered', style: TextStyle(fontSize: 10, color: AppColors.ink45)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Active Region Readout
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.canvas,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.ink14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: activeColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              activeMetric.title,
                              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        activeMetric.description,
                        style: TextStyle(fontSize: 11.5, color: AppColors.ink70, height: 1.45),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.ink06,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: activeColor),
                  ),
                  child: Text(
                    '${activeMetric.heat}° · ${AppColors.thermalLabelForHeat(activeMetric.heat)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: activeColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _modePill({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.canvas : AppColors.ink70,
          ),
        ),
      ),
    );
  }

  BrainRegionId? _hitTestRegion(double nx, double ny) {
    if (nx < 0.44 && ny < 0.56) return BrainRegionId.pfc;
    if (nx < 0.42 && ny >= 0.56) return BrainRegionId.amygdala;
    if (nx >= 0.42 && nx < 0.62 && ny >= 0.42) return BrainRegionId.reward;
    if (nx >= 0.44) return BrainRegionId.hippo;
    return null;
  }
}

class _BrainThermalPainter extends CustomPainter {
  const _BrainThermalPainter({
    required this.metrics,
    required this.selectedRegion,
  });

  final Map<BrainRegionId, BrainRegionMetric> metrics;
  final BrainRegionId selectedRegion;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 320.0;
    final sy = size.height / 205.0;
    Offset pt(double x, double y) => Offset(x * sx, y * sy);

    // Brainstem contour
    final stemPath = Path()
      ..moveTo(pt(138, 164).dx, pt(138, 164).dy)
      ..cubicTo(pt(136, 178).dx, pt(136, 178).dy, pt(142, 192).dx, pt(142, 192).dy, pt(152, 197).dx, pt(152, 197).dy)
      ..lineTo(pt(166, 197).dx, pt(166, 197).dy)
      ..cubicTo(pt(164, 184).dx, pt(164, 184).dy, pt(166, 172).dx, pt(166, 172).dy, pt(172, 162).dx, pt(172, 162).dy);
    canvas.drawPath(
      stemPath,
      Paint()
        ..color = AppColors.ink.withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    // 1. Prefrontal Cortex
    final pfcPath = Path()
      ..moveTo(pt(44, 114).dx, pt(44, 114).dy)
      ..cubicTo(pt(36, 86).dx, pt(36, 86).dy, pt(48, 52).dx, pt(48, 52).dy, pt(76, 34).dx, pt(76, 34).dy)
      ..cubicTo(pt(96, 22).dx, pt(96, 22).dy, pt(120, 18).dx, pt(120, 18).dy, pt(142, 22).dx, pt(142, 22).dy)
      ..lineTo(pt(134, 94).dx, pt(134, 94).dy)
      ..cubicTo(pt(112, 96).dx, pt(112, 96).dy, pt(92, 106).dx, pt(92, 106).dy, pt(76, 124).dx, pt(76, 124).dy)
      ..cubicTo(pt(60, 128).dx, pt(60, 128).dy, pt(48, 124).dx, pt(48, 124).dy, pt(44, 114).dx, pt(44, 114).dy)
      ..close();

    // 2. Hippocampus / Habit Memory Arch
    final hippoPath = Path()
      ..moveTo(pt(142, 22).dx, pt(142, 22).dy)
      ..cubicTo(pt(178, 18).dx, pt(178, 18).dy, pt(222, 28).dx, pt(222, 28).dy, pt(250, 56).dx, pt(250, 56).dy)
      ..cubicTo(pt(272, 78).dx, pt(272, 78).dy, pt(278, 112).dx, pt(278, 112).dy, pt(260, 134).dx, pt(260, 134).dy)
      ..cubicTo(pt(244, 152).dx, pt(244, 152).dy, pt(214, 154).dx, pt(214, 154).dy, pt(190, 144).dx, pt(190, 144).dy)
      ..cubicTo(pt(196, 122).dx, pt(196, 122).dy, pt(190, 96).dx, pt(190, 96).dy, pt(170, 84).dx, pt(170, 84).dy)
      ..cubicTo(pt(156, 76).dx, pt(156, 76).dy, pt(144, 82).dx, pt(144, 82).dy, pt(134, 94).dx, pt(134, 94).dy)
      ..close();

    // 3. Reward Circuit (Central Core)
    final rewardPath = Path()
      ..moveTo(pt(134, 94).dx, pt(134, 94).dy)
      ..cubicTo(pt(146, 80).dx, pt(146, 80).dy, pt(168, 78).dx, pt(168, 78).dy, pt(182, 92).dx, pt(182, 92).dy)
      ..cubicTo(pt(194, 104).dx, pt(194, 104).dy, pt(194, 128).dx, pt(194, 128).dy, pt(180, 142).dx, pt(180, 142).dy)
      ..cubicTo(pt(164, 156).dx, pt(164, 156).dy, pt(138, 154).dx, pt(138, 154).dy, pt(124, 140).dx, pt(124, 140).dy)
      ..cubicTo(pt(112, 128).dx, pt(112, 128).dy, pt(118, 106).dx, pt(118, 106).dy, pt(134, 94).dx, pt(134, 94).dy)
      ..close();

    // 4. Amygdala / Triggers
    final amygdalaPath = Path()
      ..moveTo(pt(76, 124).dx, pt(76, 124).dy)
      ..cubicTo(pt(92, 106).dx, pt(92, 106).dy, pt(112, 98).dx, pt(112, 98).dy, pt(126, 106).dx, pt(126, 106).dy)
      ..cubicTo(pt(132, 122).dx, pt(132, 122).dy, pt(128, 144).dx, pt(128, 144).dy, pt(114, 154).dx, pt(114, 154).dy)
      ..cubicTo(pt(96, 162).dx, pt(96, 162).dy, pt(76, 150).dx, pt(76, 150).dy, pt(74, 134).dx, pt(74, 134).dy)
      ..close();

    void drawRegion(BrainRegionId id, Path path) {
      final heat = metrics[id]?.heat ?? 50;
      final col = AppColors.thermalColorForHeat(heat);
      final isSel = id == selectedRegion;

      canvas.drawPath(
        path,
        Paint()
          ..color = col.withValues(alpha: isSel ? 0.90 : 0.66)
          ..style = PaintingStyle.fill,
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = isSel ? AppColors.ink : AppColors.ink45
          ..style = PaintingStyle.stroke
          ..strokeWidth = isSel ? 2.4 : 1.2
          ..strokeJoin = StrokeJoin.round,
      );
    }

    drawRegion(BrainRegionId.pfc, pfcPath);
    drawRegion(BrainRegionId.hippo, hippoPath);
    drawRegion(BrainRegionId.reward, rewardPath);
    drawRegion(BrainRegionId.amygdala, amygdalaPath);

    // Cortical fold accents
    final foldPaint = Paint()
      ..color = AppColors.ink.withValues(alpha: 0.38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(
      Path()
        ..moveTo(pt(68, 70).dx, pt(68, 70).dy)
        ..quadraticBezierTo(pt(92, 62).dx, pt(92, 62).dy, pt(108, 76).dx, pt(108, 76).dy),
      foldPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(pt(168, 46).dx, pt(168, 46).dy)
        ..quadraticBezierTo(pt(198, 44).dx, pt(198, 44).dy, pt(218, 64).dx, pt(218, 64).dy),
      foldPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BrainThermalPainter oldDelegate) {
    return oldDelegate.selectedRegion != selectedRegion || oldDelegate.metrics != metrics;
  }
}
