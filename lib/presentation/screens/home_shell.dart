import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/privacy/alias_guard.dart';
import '../../core/theme/app_theme.dart';
import '../providers/app_providers.dart';
import 'dashboard_screen.dart';
import 'logger_screen.dart';
import 'patterns_screen.dart';
import 'sos_pause_screen.dart';

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _tabIndex = 0;

  void _openAliasDialog(String currentAlias) {
    final ctrl = TextEditingController(text: currentAlias);
    bool flagged = AliasGuard.containsSensitiveTerm(currentAlias);

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: AppColors.canvas,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.ink14),
          ),
          title: const Text('Change Your Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pick a nickname that doesn\'t reveal your habit.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: ctrl,
                maxLength: 24,
                onChanged: (v) => setDialogState(() {
                  flagged = AliasGuard.containsSensitiveTerm(v);
                }),
                decoration: const InputDecoration(
                  hintText: 'e.g. North Star, Iron Will…',
                  counterText: '',
                ),
              ),
              if (flagged) ...[
                const SizedBox(height: 8),
                const Text(
                  '⚠️ That name is too obvious. Try something neutral like "North Star".',
                  style: TextStyle(fontSize: 12, color: AppColors.accent),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text('Cancel', style: TextStyle(color: AppColors.ink45)),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.canvas,
              ),
              onPressed: (!flagged && ctrl.text.trim().isNotEmpty)
                  ? () async {
                      await ref.read(databaseProvider).updateAlias(ctrl.text.trim());
                      if (ctx.mounted) Navigator.of(ctx).pop();
                    }
                  : null,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(habitProfileProvider).valueOrNull;
    final alias = profile?.alias ?? 'North Star';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.ink14),
        ),
        title: GestureDetector(
          onTap: () => _openAliasDialog(alias),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.accent12,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.accent),
                ),
                child: const Icon(Icons.star_rounded, size: 20, color: AppColors.accent),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alias,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      'Private & Offline 🔒',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10.5, color: AppColors.ink45),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          // SOS Pause — prominent emergency button
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SosPauseScreen(
                    onOvercame: () => setState(() => _tabIndex = 1),
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFE63946).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: const Color(0xFFE63946).withValues(alpha: 0.6)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.emergency_rounded, size: 15, color: Color(0xFFE63946)),
                  SizedBox(width: 4),
                  Text(
                    'HELP!',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE63946),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Privacy lock
          IconButton(
            tooltip: 'Hide screen',
            icon: Icon(Icons.visibility_off_outlined, size: 20, color: AppColors.ink45),
            onPressed: () => ref.read(privacyLockedProvider.notifier).state = true,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: [
          DashboardScreen(
            onJumpToLog: () => setState(() => _tabIndex = 1),
            onJumpToPatterns: () => setState(() => _tabIndex = 2),
          ),
          LoggerScreen(
            onSavedToDashboard: () => setState(() => _tabIndex = 0),
            onJumpToPatterns: () => setState(() => _tabIndex = 2),
          ),
          const PatternsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.canvas,
        indicatorColor: AppColors.accent20,
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.accent),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note_rounded, color: AppColors.accent),
            label: 'Log Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded, color: AppColors.accent),
            label: 'My Patterns',
          ),
        ],
      ),
    );
  }
}
