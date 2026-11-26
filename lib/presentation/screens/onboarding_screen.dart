import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/privacy/alias_guard.dart';
import '../../core/theme/app_theme.dart';
import '../providers/app_providers.dart';

/// Behavioral-only scope confirmation + discreet codename setup before entering the app.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, required this.initialAlias});

  final String initialAlias;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final TextEditingController _aliasController;
  bool _scopeChecked = false;
  bool _sensitiveWarning = false;

  @override
  void initState() {
    super.initState();
    _aliasController = TextEditingController(text: widget.initialAlias);
    _aliasController.addListener(_onAliasChanged);
  }

  void _onAliasChanged() {
    final flagged = AliasGuard.containsSensitiveTerm(_aliasController.text);
    if (flagged != _sensitiveWarning) {
      setState(() => _sensitiveWarning = flagged);
    }
  }

  @override
  void dispose() {
    _aliasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canContinue = _scopeChecked &&
        _aliasController.text.trim().isNotEmpty &&
        !_sensitiveWarning;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.accent12,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.accent),
                ),
                child: const Icon(Icons.auto_awesome, color: AppColors.accent),
              ),
              const SizedBox(height: 18),
              const Text(
                'Private 16-Month Rewiring',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '100% offline. Encrypted locally with AES-256 SQLCipher.',
                style: TextStyle(fontSize: 13, color: AppColors.ink45),
              ),
              const SizedBox(height: 24),

              // Behavioral-only Scope Card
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
                    const Text(
                      'Behavioral-Only Scope Notice',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This app is built strictly for non-chemical behavioral habits where stopping abruptly carries no physical withdrawal risk. For substances such as cigarettes, alcohol, or other drugs, please seek qualified medical support.',
                      style: TextStyle(fontSize: 13, color: AppColors.ink70, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    Material(
                      color: Colors.transparent,
                      child: CheckboxListTile(
                        value: _scopeChecked,
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.accent,
                        checkColor: AppColors.canvas,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: const Text(
                          'I confirm I am tracking a non-chemical behavioral habit.',
                          style: TextStyle(fontSize: 13),
                        ),
                        onChanged: (v) => setState(() => _scopeChecked = v ?? false),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Discreet Alias Card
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
                    const Text(
                      'Choose a Neutral Codename',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Never type explicit habit names. Use a discreet nickname so nothing sensitive appears when you open the app.',
                      style: TextStyle(fontSize: 12.5, color: AppColors.ink70, height: 1.45),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _aliasController,
                      maxLength: 24,
                      decoration: const InputDecoration(
                        hintText: 'e.g., North Star',
                        counterText: '',
                      ),
                    ),
                    if (_sensitiveWarning) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.accent12,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.accent),
                        ),
                        child: const Text(
                          'Privacy nudge: Avoid explicit habit names. Pick a neutral codename like "North Star" or "Focus Path".',
                          style: TextStyle(fontSize: 12, height: 1.4),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: AliasGuard.neutralPresets.map((preset) {
                        return ActionChip(
                          label: Text(preset, style: const TextStyle(fontSize: 12)),
                          backgroundColor: AppColors.canvas,
                          side: BorderSide(color: AppColors.ink14),
                          onPressed: () {
                            _aliasController.text = preset;
                            setState(() {});
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.canvas,
                    disabledBackgroundColor: AppColors.ink14,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: canContinue
                      ? () async {
                          await ref.read(databaseProvider).completeOnboarding(
                                alias: _aliasController.text.trim(),
                              );
                        }
                      : null,
                  child: const Text(
                    'Begin Private Journey',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
