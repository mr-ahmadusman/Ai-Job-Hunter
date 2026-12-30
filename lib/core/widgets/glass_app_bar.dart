import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/theme_provider.dart';
import '../theme/app_theme_colors.dart';
import 'briefcase_sparkle_icon.dart';
import 'glass_badge.dart';

/// Top App Bar matching the Figma designs.
///
/// Supports two modes:
/// - **Onboarding/Auth mode** (`showWorkspaceChrome: false`): optional back
///   chevron + `"Job Hunter"` + theme toggle circle button.
/// - **Workspace mode** (`showWorkspaceChrome: true`): rounded gradient logo
///   tile + `"Job Hunter"` + `Auto-run` live pill + theme toggle + menu icon.
class GlassAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const GlassAppBar({
    super.key,
    this.title = 'Job Hunter',
    this.showBack = false,
    this.onBack,
    this.showWorkspaceChrome = false,
    this.autoRunEnabled = true,
    this.onMenuTap,
  });

  final String title;
  final bool showBack;
  final VoidCallback? onBack;
  final bool showWorkspaceChrome;
  final bool autoRunEnabled;
  final VoidCallback? onMenuTap;

  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final themeMode = ref.watch(themeModeProvider);

    return SafeArea(
      bottom: false,
      child: Container(
        height: preferredSize.height,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            if (showWorkspaceChrome) ...[
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [glass.logoBgStart, glass.logoBgEnd],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: glass.primaryShadow,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: BriefcaseSparkleIcon(
                    size: 22,
                    color: Colors.white,
                    strokeWidth: 1.8,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                  letterSpacing: -0.3,
                ),
              ),
              const Spacer(),
              GlassBadge(
                label: 'Auto-run',
                showPulseDot: autoRunEnabled,
              ),
              const SizedBox(width: 10),
            ] else ...[
              if (showBack) ...[
                GestureDetector(
                  onTap: onBack ?? () => Navigator.of(context).maybePop(),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 6, top: 6, bottom: 6),
                    child: Icon(
                      Icons.chevron_left_rounded,
                      size: 28,
                      color: glass.textSecondary,
                    ),
                  ),
                ),
              ],
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: glass.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const Spacer(),
            ],

            // Theme toggle circle button (Dark -> Light -> Blue Glass)
            Tooltip(
              message: 'Switch theme (${themeMode.next.label})',
              child: GestureDetector(
                onTap: () => ref.read(themeModeProvider.notifier).cycle(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: glass.textPrimary.withValues(alpha: 0.72),
                      width: 1.4,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      themeMode.icon,
                      size: 18,
                      color: glass.textPrimary,
                    ),
                  ),
                ),
              ),
            ),

            if (showWorkspaceChrome) ...[
              const SizedBox(width: 10),
              GestureDetector(
                onTap: onMenuTap,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.menu_rounded,
                    size: 24,
                    color: glass.textPrimary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
