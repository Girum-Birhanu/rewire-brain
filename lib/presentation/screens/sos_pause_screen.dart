import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// 90-second breathing exercise to calm down an urge before it takes over.
class SosPauseScreen extends StatefulWidget {
  const SosPauseScreen({super.key, required this.onOvercame});

  final VoidCallback onOvercame;

  @override
  State<SosPauseScreen> createState() => _SosPauseScreenState();
}

class _SosPauseScreenState extends State<SosPauseScreen> {
  static const int _initialSeconds = 90;
  int _secondsLeft = _initialSeconds;
  int _phaseIndex = 0; // 0: Inhale, 1: Hold, 2: Exhale
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        _timer?.cancel();
        setState(() => _secondsLeft = 0);
        return;
      }
      setState(() {
        _secondsLeft -= 1;
        if (_secondsLeft % 4 == 0) {
          _phaseIndex = (_phaseIndex + 1) % 3;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mins = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final secs = (_secondsLeft % 60).toString().padLeft(2, '0');

    final bool done = _secondsLeft == 0;

    final phaseData = [
      {'label': 'Breathe In', 'color': AppColors.accent, 'icon': Icons.air_rounded},
      {'label': 'Hold', 'color': AppColors.thermalWarm, 'icon': Icons.pause_circle_outline_rounded},
      {'label': 'Breathe Out', 'color': AppColors.thermalCool, 'icon': Icons.wind_power_rounded},
    ];

    final currentPhase = done ? null : phaseData[_phaseIndex];
    final scale = done ? 1.0 : (_phaseIndex == 2 ? 0.88 : 1.32);
    final circleColor = done
        ? AppColors.accent
        : (currentPhase!['color'] as Color);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Calm Down Exercise',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              // Top instruction banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.accent12,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
                ),
                child: Text(
                  done
                      ? 'You made it through! Urges always pass. You\'re stronger than you think.'
                      : 'Follow the circle. Breathe along with it. The urge will fade.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, height: 1.5),
                ),
              ),
              const Spacer(),

              // Animated breathing circle
              AnimatedScale(
                scale: scale,
                duration: const Duration(milliseconds: 3600),
                curve: Curves.easeInOut,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: circleColor.withValues(alpha: 0.15),
                    border: Border.all(color: circleColor, width: 3),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (done) ...[
                        const Icon(Icons.emoji_events_rounded, size: 48, color: AppColors.accent),
                        const SizedBox(height: 4),
                        const Text('Done!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      ] else ...[
                        Icon(
                          currentPhase!['icon'] as IconData,
                          size: 36,
                          color: circleColor,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$mins:$secs',
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentPhase['label'] as String,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: circleColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Phase guide
              if (!done) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    final isActive = _phaseIndex == i;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.accent20 : AppColors.canvas,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: isActive ? AppColors.accent : AppColors.ink14,
                        ),
                      ),
                      child: Text(
                        [' In', 'Hold', 'Out'][i],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isActive ? AppColors.accent : AppColors.ink45,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
              ],

              const Spacer(),

              // CTA button
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.canvas,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onOvercame();
                  },
                  icon: const Icon(Icons.check_circle_rounded, size: 22),
                  label: const Text(
                    'I overcame it! Log my win',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Go back',
                  style: TextStyle(fontSize: 13, color: AppColors.ink45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
