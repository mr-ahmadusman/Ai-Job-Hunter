import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/job_match.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 13 — Job Detail Screen.
///
/// Matches `13 Job Detail.png`, `Light`, and `Blue Glass`.
class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({super.key});

  void _toast(BuildContext context, String message,
      {GlassToastType type = GlassToastType.info}) {
    showGlassToast(context, message, type: type);
  }

  Future<void> _copy(BuildContext context, String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      _toast(context, '$label copied to clipboard.', type: GlassToastType.copied);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final job = ref.watch(selectedJobProvider);
    final isStrong = job.matchStrength == MatchStrength.strong;
    final dotColor = isStrong
        ? glass.liveGreen
        : (glass.isDark ? const Color(0xFFF5B841) : const Color(0xFFB47409));

    return GlassScaffold(
      appBar: const GlassAppBar(
        title: 'Job Hunter',
        showWorkspaceChrome: true,
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: GlassBottomNav(
        currentIndex: 2,
        onTap: (index) {
          ref.read(activeTabProvider.notifier).state = index;
          context.go(AppRoutes.home);
        },
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Icon(
                        Icons.chevron_left_rounded,
                        size: 22,
                        color: glass.textAccent,
                      ),
                    ),
                  ),
                  Text(
                    'MATCH DETAILS',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                      color: glass.textAccent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                job.role,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.5,
                  height: 1.15,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${job.company} · ${job.workMode} · ${job.location}',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 12),

              // Match & Status pills
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GlassBadge(
                    label: job.matchStrength.label,
                    showPulseDot: true,
                    dotColor: dotColor,
                  ),
                  GlassBadge(label: job.status.label),
                ],
              ),
              const SizedBox(height: 16),

              // Structured facts glass card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _FactCell(label: 'Salary', value: job.salary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _FactCell(label: 'Type', value: job.type),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _FactCell(label: 'Level', value: job.level),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child:
                              _FactCell(label: 'Posted', value: job.postedAgo),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: _FactCell(label: 'Email', value: job.email),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 4,
                          child: _FactCell(label: 'Source', value: job.source),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _FactCell(
                      label: 'Tags',
                      value: job.tags.join(' · '),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              Text(
                'About the role',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                job.description,
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 18),

              // 6-button compact glass grid
              Row(
                children: [
                  Expanded(
                    child: _CompactActionPill(
                      label: 'Job page',
                      onTap: () => _toast(context, 'Opening ${job.url}'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _CompactActionPill(
                      label: 'My CV',
                      onTap: () => context.push(AppRoutes.cvPreview),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _CompactActionPill(
                      label: 'Copy Email',
                      onTap: () => _copy(context, job.email, 'Email'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: _CompactActionPill(
                      label: 'Copy Cover Letter',
                      onTap: () =>
                          _copy(context, job.coverLetter, 'Cover letter'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: _CompactActionPill(
                      label: 'Applied',
                      onTap: () {
                        ref.read(jobsProvider.notifier).updateStatus(
                              job.id,
                              JobMatchStatus.applied,
                            );
                        _toast(context, 'Marked as Applied.');
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: _CompactActionPill(
                      label: 'Skip',
                      onTap: () async {
                        final confirmed = await showSkipJobConfirmationSheet(
                          context,
                          roleTitle: job.role,
                          company: job.company,
                        );
                        if (confirmed && context.mounted) {
                          ref.read(jobsProvider.notifier).updateStatus(
                                job.id,
                                JobMatchStatus.skipped,
                              );
                          _toast(
                            context,
                            'Skipped ${job.company}.',
                            type: GlassToastType.warning,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Primary CTAs
              GlassButton(
                label: 'Draft email + CV',
                leading: const Icon(
                  Icons.mail_outline_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                onPressed: () {
                  context.push('${AppRoutes.cvCoverPreview}?tab=2');
                },
              ),
              const SizedBox(height: 10),
              GlassButton(
                label: 'CV + cover letter',
                variant: GlassButtonVariant.secondary,
                height: 50,
                leading: Icon(
                  Icons.description_outlined,
                  size: 18,
                  color: glass.textPrimary,
                ),
                onPressed: () {
                  context.push('${AppRoutes.cvCoverPreview}?tab=0');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FactCell extends StatelessWidget {
  const _FactCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: glass.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: glass.textPrimary,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _CompactActionPill extends StatelessWidget {
  const _CompactActionPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      onTap: onTap,
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: glass.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
