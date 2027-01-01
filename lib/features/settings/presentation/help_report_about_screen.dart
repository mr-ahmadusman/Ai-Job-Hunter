import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 21 — Help, Report a Problem & About.
class HelpReportAboutScreen extends StatefulWidget {
  const HelpReportAboutScreen({super.key});

  @override
  State<HelpReportAboutScreen> createState() => _HelpReportAboutScreenState();
}

class _HelpReportAboutScreenState extends State<HelpReportAboutScreen> {
  final _messageController = TextEditingController();
  final _emailController = TextEditingController();
  bool _includeTechDetails = true;
  bool _showUpdateBanner = true;

  @override
  void dispose() {
    _messageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _sendReport() {
    FocusScope.of(context).unfocus();
    if (_messageController.text.trim().isEmpty) {
      showGlassToast(
        context,
        'Please describe the issue before sending.',
        type: GlassToastType.warning,
      );
      return;
    }
    _messageController.clear();
    showGlassToast(
      context,
      'Report sent! Our team will review it shortly.',
      type: GlassToastType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SUPPORT & ABOUT',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                    color: glass.textAccent,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Help & Feedback',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.6,
                    color: glass.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // Active users badge
                const GlassBadge(
                  label: '1,420 active job hunters online',
                  showPulseDot: true,
                ),
                const SizedBox(height: 14),

                if (_showUpdateBanner) ...[
                  UpdateAvailableBanner(
                    version: 'v2.1.0',
                    onUpdate: () => showGlassToast(
                      context,
                      'You are on the latest version (v2.1.0).',
                      type: GlassToastType.success,
                    ),
                    onDismiss: () => setState(() => _showUpdateBanner = false),
                  ),
                  const SizedBox(height: 14),
                ],

                // Quick Start Guide link
                GlassCard(
                  borderRadius: 18,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  onTap: () => context.push(AppRoutes.quickStart),
                  child: Row(
                    children: [
                      Icon(
                        Icons.menu_book_outlined,
                        size: 20,
                        color: glass.textAccent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Quick Start Guide',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: glass.iconMuted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Report a Problem form
                Text(
                  'Report a Problem',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                GlassCard(
                  borderRadius: 20,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _messageController,
                        maxLines: 4,
                        style: TextStyle(
                          fontSize: 14.5,
                          color: glass.textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Tell us what went wrong...',
                          hintStyle: TextStyle(color: glass.textMuted),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      Divider(color: glass.dividerColor, height: 20),
                      GlassTextField(
                        hint: 'Optional email for follow-up',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () => setState(
                          () => _includeTechDetails = !_includeTechDetails,
                        ),
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: _includeTechDetails
                                    ? glass.accent
                                    : glass.inputFill,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: _includeTechDetails
                                      ? glass.accent
                                      : glass.borderSpecular,
                                ),
                              ),
                              child: _includeTechDetails
                                  ? const Icon(
                                      Icons.check_rounded,
                                      size: 14,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Include anonymous technical details (v2.1.0)',
                                style: TextStyle(
                                  fontSize: 12.8,
                                  color: glass.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      GlassButton(
                        label: 'Send Report',
                        height: 48,
                        onPressed: _sendReport,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                GlassButton(
                  label: 'Check for Updates (v2.1.0)',
                  variant: GlassButtonVariant.secondary,
                  height: 48,
                  onPressed: () => showGlassToast(
                    context,
                    'Job Hunter v2.1.0 is up to date!',
                    type: GlassToastType.info,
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
