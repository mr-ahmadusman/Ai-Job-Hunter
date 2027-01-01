import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/job_match.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 15 — CV / Cover Letter / Email Draft Review ("Review your draft").
///
/// Matches:
/// - `15 CV Cover Preview.png` (Tailored CV)
/// - `15 CV Cover Preview · Cover letter.png`
/// - `15 CV Cover Preview · Email draft.png`
class CvCoverPreviewScreen extends ConsumerStatefulWidget {
  const CvCoverPreviewScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  ConsumerState<CvCoverPreviewScreen> createState() =>
      _CvCoverPreviewScreenState();
}

class _CvCoverPreviewScreenState extends ConsumerState<CvCoverPreviewScreen> {
  late int _tabIndex;

  static const _tabs = ['Tailored CV', 'Cover Letter', 'Email Draft'];

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 2);
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final job = ref.watch(selectedJobProvider);
    final profile = ref.watch(userProfileProvider);
    final cv = ref.watch(cvProfileProvider);
    final pdfName = '${profile.name.replaceAll(' ', '_')}_Tailored_CV.pdf';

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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 102),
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
                    'APPLICATION KIT',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                      color: glass.textAccent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Review your draft',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${job.company} · ${job.role}',
                style: TextStyle(
                  fontSize: 14,
                  color: glass.textSecondary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),

              // 3 interactive pill tabs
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
                                fontSize: 12.8,
                                fontWeight: FontWeight.w600,
                                color: active
                                    ? glass.onPrimary
                                    : glass.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),

              // Tab content with smooth AnimatedSwitcher
              Expanded(
                child: SingleChildScrollView(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: switch (_tabIndex) {
                      0 => _TailoredCvTab(
                          key: const ValueKey('tab_cv'),
                          pdfName: pdfName,
                          name: profile.name,
                          headline: cv.headline,
                          skills: cv.skills,
                        ),
                      1 => _CoverLetterTab(
                          key: const ValueKey('tab_cover'),
                          coverLetter: job.coverLetter,
                          onCopy: () async {
                            await Clipboard.setData(
                              ClipboardData(text: job.coverLetter),
                            );
                            _toast('Cover letter copied to clipboard.');
                          },
                        ),
                      _ => _EmailDraftTab(
                          key: const ValueKey('tab_email'),
                          to: job.email,
                          subject: 'Application: ${job.role}',
                          attachment: pdfName,
                          body: job.emailBody,
                        ),
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Bottom action buttons per tab
              if (_tabIndex == 0)
                Row(
                  children: [
                    Expanded(
                      child: GlassButton(
                        label: 'Share',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        leading: Icon(
                          Icons.ios_share_rounded,
                          size: 18,
                          color: glass.textPrimary,
                        ),
                        onPressed: () => _toast('Sharing $pdfName...'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlassButton(
                        label: 'Download',
                        height: 48,
                        leading: const Icon(
                          Icons.description_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                        onPressed: () => _toast('Saved $pdfName to Downloads.'),
                      ),
                    ),
                  ],
                )
              else if (_tabIndex == 1)
                GlassButton(
                  label: 'Share',
                  variant: GlassButtonVariant.secondary,
                  height: 48,
                  leading: Icon(
                    Icons.ios_share_rounded,
                    size: 18,
                    color: glass.textPrimary,
                  ),
                  onPressed: () => _toast('Sharing cover letter...'),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: GlassButton(
                        label: 'Save Draft',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        leading: Icon(
                          Icons.description_outlined,
                          size: 18,
                          color: glass.textPrimary,
                        ),
                        onPressed: () => _toast('Draft saved for ${job.company}.'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlassButton(
                        label: 'Send',
                        height: 48,
                        leading: const Icon(
                          Icons.send_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          ref.read(jobsProvider.notifier).updateStatus(
                                job.id,
                                JobMatchStatus.applied,
                              );
                          _toast('Application sent to ${job.email}!');
                        },
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TailoredCvTab extends StatelessWidget {
  const _TailoredCvTab({
    super.key,
    required this.pdfName,
    required this.name,
    required this.headline,
    required this.skills,
  });

  final String pdfName;
  final String name;
  final String headline;
  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      borderRadius: 22,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.description_outlined,
                  size: 18, color: glass.textSecondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  pdfName,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                'PDF',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: glass.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GlassCard(
            inner: true,
            borderRadius: 16,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TAILORED CV · PAGE 1',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                    color: glass.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  headline,
                  style: TextStyle(
                    fontSize: 14,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Divider(color: glass.dividerColor, height: 1),
                const SizedBox(height: 12),
                Text(
                  'PROFILE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                    color: glass.textMuted,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Six years building cloud applications, .NET APIs, and React workflows for distributed teams.',
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  skills.join(' · '),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoverLetterTab extends StatelessWidget {
  const _CoverLetterTab({
    super.key,
    required this.coverLetter,
    required this.onCopy,
  });

  final String coverLetter;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      borderRadius: 22,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Cover letter',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onCopy,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: glass.glassInnerFill,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: glass.borderSpecular, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.copy_rounded,
                          size: 14, color: glass.textPrimary),
                      const SizedBox(width: 6),
                      Text(
                        'Copy',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            coverLetter,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.55,
              color: glass.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmailDraftTab extends StatelessWidget {
  const _EmailDraftTab({
    super.key,
    required this.to,
    required this.subject,
    required this.attachment,
    required this.body,
  });

  final String to;
  final String subject;
  final String attachment;
  final String body;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      borderRadius: 22,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _EmailFieldRow(label: 'To', value: to),
          Divider(color: glass.dividerColor, height: 22),
          _EmailFieldRow(label: 'Subject', value: subject),
          Divider(color: glass.dividerColor, height: 22),
          _EmailFieldRow(label: 'Attachment', value: attachment),
          Divider(color: glass.dividerColor, height: 22),
          Text(
            body,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.55,
              color: glass.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmailFieldRow extends StatelessWidget {
  const _EmailFieldRow({required this.label, required this.value});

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
          style: TextStyle(fontSize: 12, color: glass.textMuted),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: glass.textPrimary,
          ),
        ),
      ],
    );
  }
}
