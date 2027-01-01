import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/phase2_providers.dart';
import '../../../core/widgets/widgets.dart';
import '../../activity/presentation/activity_workspace_screen.dart';
import '../../filter/presentation/filter_preferences_screen.dart';
import '../../jobs/presentation/job_matches_list_screen.dart';
import '../../profile/presentation/profile_workspace_screen.dart';
import 'home_dashboard_screen.dart';

/// Main workspace shell entered after Phase 1 (`Start Finding Jobs →`).
///
/// Hosts the persistent workspace [GlassAppBar] and floating [GlassBottomNav]
/// across all 5 tabs: Home (09), Filter (10), Jobs (12), Activity (16), Profile (17).
class HomeShellScreen extends ConsumerWidget {
  const HomeShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabIndex = ref.watch(activeTabProvider);

    const pages = [
      HomeDashboardScreen(),
      FilterPreferencesScreen(),
      JobMatchesListScreen(),
      ActivityWorkspaceScreen(),
      ProfileWorkspaceScreen(),
    ];

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showWorkspaceChrome: true,
        onMenuTap: () => showWorkspaceMenuSheet(
          context,
          onSelectProfile: () => ref.read(activeTabProvider.notifier).state = 4,
        ),
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: GlassBottomNav(
        currentIndex: tabIndex,
        onTap: (index) => ref.read(activeTabProvider.notifier).state = index,
      ),
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          child: KeyedSubtree(
            key: ValueKey(tabIndex),
            child: pages[tabIndex],
          ),
        ),
      ),
    );
  }
}
