import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../providers/app_providers.dart';

/// Masks the screen in the app switcher and gates re-entry with OS biometrics/PIN.
class StealthLockOverlay extends ConsumerWidget {
  const StealthLockOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Positioned.fill(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          color: AppColors.canvas.withValues(alpha: 0.90),
          padding: const EdgeInsets.all(28),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: AppColors.accent12,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.accent, width: 1.5),
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.accent,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Stealth Lock Active',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Text(
                  'Screen content is masked. No habit names or logs are visible in the app switcher.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppColors.ink45, height: 1.5),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.canvas,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () async {
                    final ok = await ref.read(securityManagerProvider).authenticateUser();
                    if (ok) {
                      ref.read(privacyLockedProvider.notifier).state = false;
                    }
                  },
                  child: const Text(
                    'Unlock with Biometrics',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
