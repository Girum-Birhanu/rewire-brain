import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/rewiring_models.dart';

enum RecoveryGraphMode { urges, rewireCurve }

/// Interactive vector graph toggling between chronological Urge Intensity (with thermal fill)
/// and the 16-month (480-day) neuroplasticity rewiring curve.
class RecoveryGraphWidget extends StatefulWidget {
  const RecoveryGraphWidget({
    super.key,
    required this.logs,
    required this.cleanDays,
  });

  final List<LogRecordSnapshot> logs;
  final int cleanDays;

  @override
  State<RecoveryGraphWidget> createState() => _RecoveryGraphWidgetState();
}

class _RecoveryGraphWidgetState extends State<RecoveryGraphWidget> {
  RecoveryGraphMode _mode = RecoveryGraphMode.urges;
  int? _selectedIdx;

  @override
  Widget build(BuildContext context) {
    final chronological = widget.logs.take(10).toList().reversed.toList();
    final activePoint = (_selectedIdx != null && _selectedIdx! < chronological.length)
        ? chronological[_selectedIdx!]
        : (chronological.isNotEmpty ? chronological.last : null);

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
                      'RECOVERY GRAPH',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink70,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _mode == RecoveryGraphMode.urges
                          ? 'Urge intensity (1–5) across recent logs'
                          : '16-month (480-day) rewiring curve',
                      style: TextStyle(fontSize: 11, color: AppColors.ink45),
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
                    _pill('Urges', _mode == RecoveryGraphMode.urges, () {
                      setState(() {
                        _mode = RecoveryGraphMode.urges;
                        _selectedIdx = null;
                      });
                    }),
                    _pill('480d', _mode == RecoveryGraphMode.rewireCurve, () {
                      setState(() => _mode = RecoveryGraphMode.rewireCurve);
                    }),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.canvas,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.ink14),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return GestureDetector(
                        onTapDown: (details) {
                          if (_mode != RecoveryGraphMode.urges || chronological.isEmpty) {
                            return;
                          }
                          final padL = 26.0;
                          final padR = 14.0;
                          final plotW = constraints.maxWidth - padL - padR;
                          final frac = ((details.localPosition.dx - padL) / plotW).clamp(0.0, 1.0);
                          final idx = chronological.length == 1
                              ? 0
                              : (frac * (chronological.length - 1)).round();
                          setState(() => _selectedIdx = idx);
                        },
                        child: CustomPaint(
                          size: Size(constraints.maxWidth, 150),
                          painter: _RecoveryGraphPainter(
                            mode: _mode,
                            chronological: chronological,
                            selectedIdx: _selectedIdx,
                            cleanDays: widget.cleanDays,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Divider(height: 1, color: AppColors.ink14),
                const SizedBox(height: 8),
                if (_mode == RecoveryGraphMode.rewireCurve)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Current: Day ${widget.cleanDays} / $kTotalRewireDays (${((widget.cleanDays / kTotalRewireDays) * 100).toStringAsFixed(1)}%)',
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '16m Horizon',
                        style: TextStyle(fontSize: 11, color: AppColors.thermalCool),
                      ),
                    ],
                  )
                else if (activePoint == null)
                  Text(
                    'Log check-ins to plot your urge intensity trend.',
                    style: TextStyle(fontSize: 11.5, color: AppColors.ink45),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${activePoint.outcome == 'fall' ? 'Fall' : 'Resisted'} (${activePoint.intensity}/5) · ${activePoint.thought}',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: activePoint.outcome == 'fall'
                                ? AppColors.thermalHot
                                : AppColors.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        activePoint.timeWindow,
                        style: TextStyle(fontSize: 11, color: AppColors.ink45),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(String label, bool active, VoidCallback onTap) {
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
}

class _RecoveryGraphPainter extends CustomPainter {
  const _RecoveryGraphPainter({
    required this.mode,
    required this.chronological,
    required this.selectedIdx,
    required this.cleanDays,
  });

  final RecoveryGraphMode mode;
  final List<LogRecordSnapshot> chronological;
  final int? selectedIdx;
  final int cleanDays;

  @override
  void paint(Canvas canvas, Size size) {
    const padL = 26.0;
    const padR = 14.0;
    const padT = 14.0;
    const padB = 22.0;
    final plotW = size.width - padL - padR;
    final plotH = size.height - padT - padB;

    final gridPaint = Paint()
      ..color = AppColors.ink14
      ..strokeWidth = 1;

    for (final frac in [0.0, 0.5, 1.0]) {
      final y = padT + plotH * frac;
      canvas.drawLine(Offset(padL, y), Offset(size.width - padR, y), gridPaint);
    }

    if (mode == RecoveryGraphMode.rewireCurve) {
      final line = Path();
      final area = Path();
      for (int m = 0; m <= 16; m++) {
        final norm = m / 16.0;
        final x = padL + norm * plotW;
        final prog = math.pow(norm, 0.78).toDouble();
        final y = padT + plotH * (1 - prog);
        if (m == 0) {
          line.moveTo(x, y);
          area.moveTo(x, padT + plotH);
          area.lineTo(x, y);
        } else {
          line.lineTo(x, y);
          area.lineTo(x, y);
        }
      }
      area.lineTo(padL + plotW, padT + plotH);
      area.close();

      canvas.drawPath(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.accent.withValues(alpha: 0.36),
              AppColors.accent.withValues(alpha: 0.02),
            ],
          ).createShader(Rect.fromLTWH(padL, padT, plotW, plotH)),
      );
      canvas.drawPath(
        line,
        Paint()
          ..color = AppColors.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round,
      );

      final currNorm = (cleanDays / kTotalRewireDays).clamp(0.0, 1.0);
      final cx = padL + currNorm * plotW;
      final cy = padT + plotH * (1 - math.pow(currNorm, 0.78).toDouble());
      canvas.drawCircle(Offset(cx, cy), 5.5, Paint()..color = AppColors.thermalCool);
      canvas.drawCircle(
        Offset(cx, cy),
        5.5,
        Paint()
          ..color = AppColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      );
      return;
    }

    if (chronological.isEmpty) return;

    final pts = <Offset>[];
    for (int i = 0; i < chronological.length; i++) {
      final x = chronological.length == 1
          ? padL + plotW / 2
          : padL + (i / (chronological.length - 1)) * plotW;
      final y = padT + plotH * (1 - (chronological[i].intensity - 1) / 4.0);
      pts.add(Offset(x, y));
    }

    if (pts.length > 1) {
      final line = Path()..moveTo(pts.first.dx, pts.first.dy);
      final area = Path()
        ..moveTo(pts.first.dx, padT + plotH)
        ..lineTo(pts.first.dx, pts.first.dy);
      for (int i = 1; i < pts.length; i++) {
        line.lineTo(pts[i].dx, pts[i].dy);
        area.lineTo(pts[i].dx, pts[i].dy);
      }
      area.lineTo(pts.last.dx, padT + plotH);
      area.close();

      canvas.drawPath(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.thermalHot.withValues(alpha: 0.32),
              AppColors.thermalWarm.withValues(alpha: 0.16),
              AppColors.accent.withValues(alpha: 0.03),
            ],
          ).createShader(Rect.fromLTWH(padL, padT, plotW, plotH)),
      );
      canvas.drawPath(
        line,
        Paint()
          ..color = AppColors.ink70
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..strokeJoin = StrokeJoin.round,
      );
    }

    for (int i = 0; i < pts.length; i++) {
      final isFall = chronological[i].outcome == 'fall';
      final isSel = selectedIdx == i;
      final r = isSel ? 6.5 : 4.8;
      canvas.drawCircle(
        pts[i],
        r,
        Paint()..color = isFall ? AppColors.thermalHot : AppColors.accent,
      );
      canvas.drawCircle(
        pts[i],
        r,
        Paint()
          ..color = AppColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = isSel ? 2.2 : 1.3,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RecoveryGraphPainter oldDelegate) {
    return oldDelegate.mode != mode ||
        oldDelegate.selectedIdx != selectedIdx ||
        oldDelegate.cleanDays != cleanDays ||
        oldDelegate.chronological.length != chronological.length;
  }
}
