import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/job_match.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 19 — Application Tracker (Applied, Drafted, Skipped).
class ApplicationTrackerScreen extends ConsumerStatefulWidget {
  const ApplicationTrackerScreen({super.key});

  @override
  ConsumerState<ApplicationTrackerScreen> createState() =>
      _ApplicationTrackerScreenState();
}

class _ApplicationTrackerScreenState
    extends ConsumerState<ApplicationTrackerScreen> {
  int _tabIndex = 0;

  static const _tabs = ['Applied', 'Drafted', 'Skipped'];

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final allJobs = ref.watch(jobsProvider);

    final filtered = allJobs.where((job) {
      return switch (_tabIndex) {
        0 => job.status == JobMatchStatus.applied,
        1 => job.status == JobMatchStatus.readyToDraft ||
            job.status == JobMatchStatus.checked,
        _ => job.status == JobMatchStatus.skipped,
      };
    }).toList();

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'HISTORY',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Application Tracker',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              // Filter tabs
              Row(
                children: List.generate(_tabs.length, (index) {
                  final active = index == _tabIndex;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: index < 2 ? 8 : 0),
                      child: GestureDetector(
                        onTap: () => setState(() => _tabIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            gradient: active
                                ? LinearGradient(
                                    colors: [
                                      glass.primaryGradientStart,
                                      glass.primaryGradientEnd,
                                    ],
                                  )
                                : null,
                            color: active ? null : glass.glassFill,
                            border: Border.all(
                              color: active
                                  ? Colors.white.withValues(alpha: 0.22)
                                  : glass.borderSpecular,
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              _tabs[index],
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: active
                                    ? glass.onPrimary
                                    : glass.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: filtered.isEmpty
                      ? Center(
                          key: ValueKey('empty_$_tabIndex'),
                          child: GlassCard(
                            borderRadius: 20,
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'No ${_tabs[_tabIndex].toLowerCase()} roles yet.',
                              style: TextStyle(
                                fontSize: 14.5,
                                color: glass.textSecondary,
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          key: ValueKey('list_$_tabIndex'),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final job = filtered[index];
                            return GlassCard(
                              borderRadius: 20,
                              padding: const EdgeInsets.all(16),
                              onTap: () {
                                ref.read(selectedJobIdProvider.notifier).state =
                                    job.id;
                                context.push(AppRoutes.jobDetail);
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          job.company,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: glass.textSecondary,
                                          ),
                                        ),
                                      ),
                                      GlassBadge(
                                        label: _tabs[_tabIndex],
                                        showPulseDot: _tabIndex == 0,
                                        dotColor: glass.liveGreen,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    job.role,
                                    style: TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w600,
                                      color: glass.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${job.workMode} · ${job.location} · ${job.postedAgo}',
                                    style: TextStyle(
                                      fontSize: 12.8,
                                      color: glass.textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GlassButton(
                                          label: 'View Job',
                                          variant: GlassButtonVariant.secondary,
                                          height: 38,
                                          onPressed: () {
                                            ref
                                                .read(selectedJobIdProvider
                                                    .notifier)
                                                .state = job.id;
                                            context.push(AppRoutes.jobDetail);
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: GlassButton(
                                          label: 'CV Preview',
                                          height: 38,
                                          onPressed: () {
                                            ref
                                                .read(selectedJobIdProvider
                                                    .notifier)
                                                .state = job.id;
                                            context.push(
                                              '${AppRoutes.cvCoverPreview}?tab=0',
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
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
