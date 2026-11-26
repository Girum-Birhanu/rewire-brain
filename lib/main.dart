import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/security/key_manager.dart';
import 'core/theme/app_theme.dart';
import 'data/local/app_database.dart';
import 'presentation/providers/app_providers.dart';
import 'presentation/screens/home_shell.dart';
import 'presentation/screens/onboarding_screen.dart';
import 'presentation/screens/splash_intro_screen.dart';
import 'presentation/screens/stealth_lock_overlay.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final security = SecurityManager();
  final db = await AppDatabase.openEncrypted(security);

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        securityManagerProvider.overrideWithValue(security),
      ],
      child: const NorthStarApp(),
    ),
  );
}

class NorthStarApp extends ConsumerStatefulWidget {
  const NorthStarApp({super.key});

  @override
  ConsumerState<NorthStarApp> createState() => _NorthStarAppState();
}

class _NorthStarAppState extends ConsumerState<NorthStarApp>
    with WidgetsBindingObserver {
  bool _splashDone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Automatically blurs & locks the viewport whenever the app moves into the OS app switcher.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      final profile = ref.read(habitProfileProvider).valueOrNull;
      if (profile?.biometricLockEnabled ?? true) {
        ref.read(privacyLockedProvider.notifier).state = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show the 3-page illustrated splash on very first launch.
    if (!_splashDone) {
      return MaterialApp(
        title: 'Rewire Brain',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(),
        home: SplashIntroScreen(
          onDone: () => setState(() => _splashDone = true),
        ),
      );
    }

    final profileAsync = ref.watch(habitProfileProvider);
    final isLocked = ref.watch(privacyLockedProvider);

    return MaterialApp(
      title: 'Rewire Brain',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(),
      home: Stack(
        children: [
          profileAsync.when(
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (err, _) => Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('Unable to open local encrypted store: $err'),
                ),
              ),
            ),
            data: (profile) => profile.scopeAcknowledged
                ? const HomeShell()
                : OnboardingScreen(initialAlias: profile.alias),
          ),
          if (isLocked) const StealthLockOverlay(),
        ],
      ),
    );
  }
}
