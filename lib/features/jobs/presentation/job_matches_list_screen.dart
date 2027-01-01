import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/job_match.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';
import 'widgets/job_match_card.dart';

/// Screen 12 — Live Job Matches List.
///
/// Matches `12 Job Matches List.png`, `Light`, and `Blue Glass`.
class JobMatchesListScreen extends ConsumerStatefulWidget {
  const JobMatchesListScreen({super.key});

  @override
  ConsumerState<JobMatchesListScreen> createState() =>
      _JobMatchesListScreenState();
}

class _JobMatchesListScreenState extends ConsumerState<JobMatchesListScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scanController;
  final _searchController = TextEditingController();

  static const _filterChips = [
    'Ready to draft',
    'Apply on site',
    'All matches',
    'Done',
    'Everything',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.text = ref.read(jobSearchQueryProvider);
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
  }

  @override
  void dispose() {
    _scanController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final allJobs = ref.watch(jobsProvider);
    final activeFilter = ref.watch(jobFilterChipProvider);
    final query = ref.watch(jobSearchQueryProvider).trim().toLowerCase();

    final filtered = allJobs.where((job) {
      final matchesChip = switch (activeFilter) {
        'Ready to draft' => job.status == JobMatchStatus.readyToDraft,
        'Apply on site' => job.status == JobMatchStatus.applyOnSite,
        'Done' => job.status == JobMatchStatus.checked ||
            job.status == JobMatchStatus.applied ||
            job.status == JobMatchStatus.skipped,
        _ => true,
      };
      final matchesQuery = query.isEmpty ||
          job.role.toLowerCase().contains(query) ||
          job.company.toLowerCase().contains(query) ||
          job.tags.any((t) => t.toLowerCase().contains(query));
      return matchesChip && matchesQuery;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 108),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'LIVE RESULTS',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
              color: glass.textAccent,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Job matches',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.6,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          // Live scan progress glass card
          GlassCard(
            borderRadius: 20,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: glass.liveGreen,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Scan in progress',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      '12 matches',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: glass.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '14 of 19 sites done, 12 matches',
                  style: TextStyle(
                    fontSize: 13,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedBuilder(
                  animation: _scanController,
                  builder: (context, _) {
                    final target = (14 / 19) *
                        CurvedAnimation(
                          parent: _scanController,
                          curve: Curves.easeOutCubic,
                        ).value;
                    return Container(
                      height: 4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: glass.progressTrack,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: target.clamp(0.05, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: glass.progressFill,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Search input
          GlassTextField(
            hint: 'Search role or company',
            controller: _searchController,
            prefixIcon: Icon(
              Icons.search_rounded,
              size: 19,
              color: glass.iconMuted,
            ),
            onChanged: (v) =>
                ref.read(jobSearchQueryProvider.notifier).state = v,
          ),
          const SizedBox(height: 14),

          // Filter chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _filterChips.map((chip) {
              final selected = chip == activeFilter;
              return GlassChip(
                label: chip,
                selected: selected,
                leading: selected
                    ? Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: glass.isDark ? Colors.white : glass.textAccent,
                      )
                    : null,
                onTap: () =>
                    ref.read(jobFilterChipProvider.notifier).state = chip,
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          if (filtered.isEmpty)
            GlassCard(
              borderRadius: 20,
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'No matches found for this filter.',
                  style: TextStyle(fontSize: 14, color: glass.textSecondary),
                ),
              ),
            )
          else
            ...filtered.map(
              (job) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: JobMatchCard(
                  job: job,
                  onTap: () {
                    ref.read(selectedJobIdProvider.notifier).state = job.id;
                    context.push(AppRoutes.jobDetail);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
