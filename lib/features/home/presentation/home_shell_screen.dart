import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';
import '../../activity/presentation/activity_placeholder_screen.dart';
import '../../filter/presentation/filter_placeholder_screen.dart';
import '../../jobs/presentation/jobs_placeholder_screen.dart';
import '../../profile/presentation/profile_placeholder_screen.dart';

/// Main workspace shell entered after Phase 1 (`Start Finding Jobs →`).
///
/// Hosts the persistent workspace [GlassAppBar] and floating [GlassBottomNav]
/// across the 5 tabs: Home, Filter, Jobs, Activity, and Profile.
class HomeShellScreen extends ConsumerStatefulWidget {
  const HomeShellScreen({super.key});

  @override
  ConsumerState<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends ConsumerState<HomeShellScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(userProfileProvider);

    final pages = [
      _Phase1CompleteHomeTab(name: profile.name.split(' ').first),
      const FilterPlaceholderScreen(),
      const JobsPlaceholderScreen(),
      const ActivityPlaceholderScreen(),
      const ProfilePlaceholderScreen(),
    ];

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showWorkspaceChrome: true,
        onMenuTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Workspace menu coming in Phase 2.'),
            ),
          );
        },
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: GlassBottomNav(
        currentIndex: _tabIndex,
        onTap: (index) => setState(() => _tabIndex = index),
      ),
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          child: KeyedSubtree(
            key: ValueKey(_tabIndex),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 96),
              child: pages[_tabIndex],
            ),
          ),
        ),
      ),
    );
  }
}

class _Phase1CompleteHomeTab extends StatelessWidget {
  const _Phase1CompleteHomeTab({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'YOUR JOB SEARCH',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: glass.textAccent,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Welcome, $name',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.6,
            color: glass.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Phase 1 setup is complete. Full dashboard arrives in Phase 2.',
          style: TextStyle(
            fontSize: 14.5,
            color: glass.textSecondary,
          ),
        ),
        const SizedBox(height: 22),
        GlassCard(
          borderRadius: 22,
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: glass.liveGreenBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.auto_awesome_outlined,
                  color: glass.liveGreen,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI Engine: Auto · Live',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: glass.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Managed on backend — no API keys needed.',
                      style: TextStyle(
                        fontSize: 13,
                        color: glass.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
