import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/rewiring_models.dart';
import '../providers/app_providers.dart';

/// Step-by-step wizard: one big question per page, easy for anyone to use.
class LoggerScreen extends ConsumerStatefulWidget {
  const LoggerScreen({
    super.key,
    required this.onSavedToDashboard,
    required this.onJumpToPatterns,
  });

  final VoidCallback onSavedToDashboard;
  final VoidCallback onJumpToPatterns;

  @override
  ConsumerState<LoggerScreen> createState() => _LoggerScreenState();
}

class _LoggerScreenState extends ConsumerState<LoggerScreen> {
  final _pageCtrl = PageController();
  int _step = 0;
  static const int _totalSteps = 5;

  // Answers
  String _outcome = '';           // 'resisted' | 'fall'
  int _intensity = 3;
  String _thought = '';
  String _activity = '';
  String _timeWindow = 'Evening';
  bool _bible = false;
  bool _prayer = false;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < _totalSteps - 1) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _step++);
    }
  }

  void _back() {
    if (_step > 0) {
      _pageCtrl.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _step--);
    }
  }

  Future<void> _submit() async {
    if (_outcome.isEmpty || _thought.isEmpty || _activity.isEmpty) return;

    await ref.read(databaseProvider).insertCheckIn(
          outcome: _outcome,
          intensity: _intensity,
          thought: _thought,
          priorActivity: _activity,
          urgeRedirect: '',
          musicMood: 'None',
          musicNote: '',
          readingBible: _bible,
          praying: _prayer,
          timeWindow: _timeWindow,
        );

    if (!mounted) return;

    if (_outcome == 'fall') {
      final summary = ref.read(patternSummaryProvider);
      await showModalBottomSheet<void>(
        context: context,
        backgroundColor: AppColors.canvas,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        builder: (ctx) => Padding(
          padding: const EdgeInsets.fromLTRB(28, 28, 28, 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('That\'s okay.', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text(
                'Everyone stumbles. Your progress is NOT erased.\nKeep going — you can do this!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.6, color: AppColors.accent),
              ),
              const SizedBox(height: 16),
              Text(
                summary.primarySummaryText,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.ink70, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.canvas,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    widget.onSavedToDashboard();
                  },
                  child: const Text('Go back home', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      if (!mounted) return;
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.canvas,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          contentPadding: const EdgeInsets.fromLTRB(28, 28, 28, 28),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events_rounded, size: 60, color: AppColors.accent),
              const SizedBox(height: 12),
              const Text('You resisted!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'That was hard, but you did it.\nYour streak keeps growing!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: AppColors.ink70, height: 1.6),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.canvas,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    widget.onSavedToDashboard();
                  },
                  child: const Text('Awesome! Go home', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar: Back + Progress ─────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 20, 0),
              child: Row(
                children: [
                  if (_step > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, size: 26),
                      onPressed: _back,
                    )
                  else
                    const SizedBox(width: 48),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Step ${_step + 1} of $_totalSteps',
                          style: TextStyle(fontSize: 13, color: AppColors.ink45),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: (_step + 1) / _totalSteps,
                            minHeight: 6,
                            backgroundColor: AppColors.ink14,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Page content ─────────────────────────────────────────
            Expanded(
              child: PageView(
                controller: _pageCtrl,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildStep1(),
                  _buildStep2(),
                  _buildStep3(),
                  _buildStep4(),
                  _buildStep5(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Step 1: What happened? ────────────────────────────────────────
  Widget _buildStep1() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('What happened?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Be honest — both answers are okay.', style: TextStyle(fontSize: 15, color: AppColors.ink45)),
          const SizedBox(height: 40),
          _bigChoiceCard(
            label: 'I resisted the urge',
            description: 'I felt the urge but didn\'t act on it.',
            value: 'resisted',
            selectedValue: _outcome,
            color: AppColors.accent,
            onTap: () {
              setState(() => _outcome = 'resisted');
              Future.delayed(const Duration(milliseconds: 200), _next);
            },
          ),
          const SizedBox(height: 16),
          _bigChoiceCard(
            label: 'I had a setback',
            description: 'I gave in. It\'s okay — logging it helps.',
            value: 'fall',
            selectedValue: _outcome,
            color: const Color(0xFFE63946),
            onTap: () {
              setState(() => _outcome = 'fall');
              Future.delayed(const Duration(milliseconds: 200), _next);
            },
          ),
        ],
      ),
    );
  }

  // ── Step 2: How strong was the urge? ─────────────────────────────
  Widget _buildStep2() {
    final labels = ['Very weak', 'Weak', 'Medium', 'Strong', 'Overwhelming'];
    final icons = [
      Icons.sentiment_very_satisfied_rounded,
      Icons.sentiment_satisfied_rounded,
      Icons.sentiment_neutral_rounded,
      Icons.sentiment_dissatisfied_rounded,
      Icons.sentiment_very_dissatisfied_rounded,
    ];
    final iconColors = [
      AppColors.thermalCalm,
      AppColors.thermalCalm,
      AppColors.thermalWarm,
      AppColors.thermalHot,
      AppColors.thermalHot,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('How strong\nwas the urge?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 40),
          Center(
            child: Icon(icons[_intensity - 1], size: 72, color: iconColors[_intensity - 1]),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                labels[_intensity - 1],
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          Slider(
            min: 1,
            max: 5,
            divisions: 4,
            value: _intensity.toDouble(),
            onChanged: (v) => setState(() => _intensity = v.round()),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Very weak', style: TextStyle(fontSize: 12, color: AppColors.ink45)),
              Text('Overwhelming', style: TextStyle(fontSize: 12, color: AppColors.ink45)),
            ],
          ),
          const Spacer(),
          _nextButton(enabled: true, onTap: _next),
        ],
      ),
    );
  }

  // ── Step 3: What were you thinking? ──────────────────────────────
  Widget _buildStep3() {
    final presets = [
      'Bored, nothing to do',
      'Stressed after a hard day',
      'Alone and isolated',
      'Just wanted a quick look',
      'Feeling down or sad',
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('What were\nyou thinking?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Pick one or write your own.', style: TextStyle(fontSize: 15, color: AppColors.ink45)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                ...presets.map((p) => _selectableRow(
                      label: p,
                      selected: _thought == p,
                      onTap: () => setState(() => _thought = p),
                    )),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _thought = v),
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: 'Or type something else…',
                    hintStyle: TextStyle(color: AppColors.ink45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    filled: true,
                    fillColor: AppColors.ink03,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: AppColors.ink14),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: AppColors.ink14),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: AppColors.accent, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _nextButton(enabled: _thought.isNotEmpty, onTap: _next),
        ],
      ),
    );
  }

  // ── Step 4: What were you doing? ─────────────────────────────────
  Widget _buildStep4() {
    final presets = [
      'Scrolling my phone in bed',
      'Working alone on my laptop',
      'Watching videos',
      'Resting, doing nothing',
      'Up very late at night',
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('What were you\ndoing before?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Pick the closest one.', style: TextStyle(fontSize: 15, color: AppColors.ink45)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                ...presets.map((p) => _selectableRow(
                      label: p,
                      selected: _activity == p,
                      onTap: () => setState(() => _activity = p),
                    )),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _activity = v),
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: 'Or describe it yourself…',
                    hintStyle: TextStyle(color: AppColors.ink45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    filled: true,
                    fillColor: AppColors.ink03,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: AppColors.ink14),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: AppColors.ink14),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: AppColors.accent, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _nextButton(enabled: _activity.isNotEmpty, onTap: _next),
        ],
      ),
    );
  }

  // ── Step 5: Time + Spiritual habits ──────────────────────────────
  Widget _buildStep5() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Almost done!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Two quick questions.', style: TextStyle(fontSize: 15, color: AppColors.ink45)),
          const SizedBox(height: 32),

          // Time of day
          const Text('When did this happen?', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          Row(
            children: PatternSummary.timeWindows.map((w) {
              final timeIcons = {
                'Morning': Icons.wb_sunny_rounded,
                'Afternoon': Icons.light_mode_rounded,
                'Evening': Icons.wb_twilight_rounded,
                'Late Night': Icons.nights_stay_rounded,
              };
              final sel = _timeWindow == w;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _timeWindow = w),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.accent20 : AppColors.ink03,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: sel ? AppColors.accent : AppColors.ink14,
                        width: sel ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(timeIcons[w] ?? Icons.access_time_rounded, size: 22, color: sel ? AppColors.accent : AppColors.ink70),
                        const SizedBox(height: 4),
                        Text(
                          w,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                            color: sel ? AppColors.accent : AppColors.ink70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 32),

          // Spiritual habits
          const Text('Did you do these today?', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _toggleTile(
                  label: 'Bible Reading',
                  value: _bible,
                  onToggle: (v) => setState(() => _bible = v),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _toggleTile(
                  label: 'Prayer',
                  value: _prayer,
                  onToggle: (v) => setState(() => _prayer = v),
                ),
              ),
            ],
          ),

          const Spacer(),

          // Final save button
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.canvas,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              ),
              onPressed: _submit,
              child: const Text(
                'Save my entry',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared widgets ────────────────────────────────────────────────

  Widget _bigChoiceCard({
    required String label,
    required String description,
    required String value,
    required String selectedValue,
    required Color color,
    required VoidCallback onTap,
  }) {
    final selected = selectedValue == value;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.14) : AppColors.ink03,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? color : AppColors.ink14, width: selected ? 2.5 : 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: selected ? color : AppColors.ink)),
                  const SizedBox(height: 4),
                  Text(description, style: TextStyle(fontSize: 14, color: AppColors.ink45, height: 1.4)),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle_rounded, color: color, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _selectableRow({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent20 : AppColors.ink03,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? AppColors.accent : AppColors.ink14, width: selected ? 2 : 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected ? AppColors.accent : AppColors.ink,
                ),
              ),
            ),
            if (selected) const Icon(Icons.check_circle_rounded, color: AppColors.accent, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _toggleTile({required String label, required bool value, required ValueChanged<bool> onToggle}) {
    return GestureDetector(
      onTap: () => onToggle(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: value ? AppColors.accent20 : AppColors.ink03,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: value ? AppColors.accent : AppColors.ink14, width: value ? 2 : 1),
        ),
        child: Column(
          children: [
            Icon(value ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                color: value ? AppColors.accent : AppColors.ink45, size: 28),
            const SizedBox(height: 8),
            Text(label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: value ? AppColors.accent : AppColors.ink70)),
          ],
        ),
      ),
    );
  }

  Widget _nextButton({required bool enabled, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: enabled ? AppColors.accent : AppColors.ink14,
          foregroundColor: AppColors.canvas,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: enabled ? onTap : null,
        child: const Text('Next', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
