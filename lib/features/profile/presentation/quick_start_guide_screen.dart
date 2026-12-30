import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 07 — Quick Start Guide with Search Coverage card and 3-step checklist.
///
/// Matches `07 Quick Start Guide.png`, `07 Quick Start Guide · Light.png`,
/// and `07 Quick Start Guide · Blue Glass.png`.
class QuickStartGuideScreen extends ConsumerWidget {
  const QuickStartGuideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final profile = ref.watch(userProfileProvider);
    final doneCount = profile.completedChecklistCount;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text(
                'ONBOARDING',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Quick start guide',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Three steps to start finding relevant roles.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 22),

              // Search coverage stats glass card
              GlassCard(
                borderRadius: 24,
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SEARCH COVERAGE',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.3,
                        color: glass.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '19',
                                style: TextStyle(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.8,
                                  color: glass.textPrimary,
                                ),
                              ),
                              Text(
                                'job sites',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: glass.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '152',
                                style: TextStyle(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.8,
                                  color: glass.textPrimary,
                                ),
                              ),
                              Text(
                                'career pages',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: glass.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Checklist header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your checklist',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: glass.textPrimary,
                    ),
                  ),
                  Text(
                    '$doneCount of 3 done',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: glass.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              _ChecklistRowCard(
                icon: Icons.person_outline_rounded,
                title: 'Complete Profile',
                subtitle: 'Add your basic details',
                done: profile.profileCompleted,
                onTap: () => context.push(AppRoutes.profileSetup),
              ),
              const SizedBox(height: 12),

              _ChecklistRowCard(
                icon: Icons.description_outlined,
                title: 'Upload CV',
                subtitle: 'Review your parsed CV',
                done: profile.cvUploaded,
                onTap: () => context.push(AppRoutes.cvPreview),
              ),
              const SizedBox(height: 12),

              _ChecklistRowCard(
                icon: Icons.search_rounded,
                title: 'Find Jobs',
                subtitle: 'Start exploring roles',
                done: profile.jobsStarted,
                onTap: () {
                  ref.read(userProfileProvider.notifier).markJobsStarted();
                  context.go(AppRoutes.home);
                },
              ),

              const Spacer(),
              GlassButton(
                label: 'Review CV',
                showArrow: true,
                onPressed: () => context.push(AppRoutes.cvPreview),
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChecklistRowCard extends StatelessWidget {
  const _ChecklistRowCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.done,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: done ? glass.liveGreenBg : glass.glassInnerFill,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: done ? glass.liveGreen.withValues(alpha: 0.5) : glass.borderSpecular,
                width: 1,
              ),
            ),
            child: Icon(
              done ? Icons.check_rounded : icon,
              size: 19,
              color: done ? glass.liveGreen : glass.textPrimary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.8,
                    color: glass.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: glass.iconMuted,
          ),
        ],
      ),
    );
  }
}
