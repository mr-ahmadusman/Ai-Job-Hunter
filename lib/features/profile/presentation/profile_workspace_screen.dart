import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 17 — Profile Workspace (Profile Tab).
///
/// Matches `Profile.png`, `Profile · Light.png`, and `Profile · Blue Glass.png`,
/// with full navigation rows to Screens 08, 11, 14, 18, 19, 20, 21, and Log out.
class ProfileWorkspaceScreen extends ConsumerWidget {
  const ProfileWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final profile = ref.watch(userProfileProvider);
    final cv = ref.watch(cvProfileProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 108),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'YOUR WORKSPACE',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
              color: glass.textAccent,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Profile',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.6,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          // Profile header card
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 62,
                  height: 62,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: glass.accent.withValues(alpha: 0.35),
                    border: Border.all(color: glass.borderSpecular, width: 2),
                    image: profile.avatarPath != null &&
                            File(profile.avatarPath!).existsSync()
                        ? DecorationImage(
                            image: FileImage(File(profile.avatarPath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: profile.avatarPath == null
                      ? const Icon(
                          Icons.person_rounded,
                          size: 32,
                          color: Colors.white,
                        )
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        cv.headline,
                        style: TextStyle(
                          fontSize: 14,
                          color: glass.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Primary centered Figma action buttons
          GlassButton(
            label: 'My CV',
            variant: GlassButtonVariant.secondary,
            height: 48,
            leading: Icon(
              Icons.description_outlined,
              size: 18,
              color: glass.textPrimary,
            ),
            onPressed: () => context.push(AppRoutes.cvPreview),
          ),
          const SizedBox(height: 10),
          GlassButton(
            label: 'Tailor a custom job',
            variant: GlassButtonVariant.secondary,
            height: 48,
            leading: Icon(
              Icons.auto_awesome_outlined,
              size: 18,
              color: glass.textPrimary,
            ),
            onPressed: () => context.push(AppRoutes.tailorCustomJob),
          ),
          const SizedBox(height: 10),
          GlassButton(
            label: 'AI engine',
            variant: GlassButtonVariant.secondary,
            height: 48,
            leading: Icon(
              Icons.bolt_rounded,
              size: 19,
              color: glass.textPrimary,
            ),
            onPressed: () => context.push(AppRoutes.aiEngine),
          ),
          const SizedBox(height: 18),

          // Workspace tools navigation rows
          _ProfileNavRow(
            icon: Icons.public_rounded,
            label: 'Sources & Coverage',
            trailingText: '19 sites · 152 pages',
            onTap: () => context.push(AppRoutes.sourcesCoverage),
          ),
          const SizedBox(height: 10),
          _ProfileNavRow(
            icon: Icons.track_changes_rounded,
            label: 'Application Tracker',
            trailingText: 'Applied · Drafted',
            onTap: () => context.push(AppRoutes.applicationTracker),
          ),
          const SizedBox(height: 10),
          _ProfileNavRow(
            icon: Icons.tune_rounded,
            label: 'Settings & Limits',
            trailingText: 'Themes · Auto-run',
            onTap: () => context.push(AppRoutes.settingsLimits),
          ),
          const SizedBox(height: 10),
          _ProfileNavRow(
            icon: Icons.help_outline_rounded,
            label: 'Help & Report a Problem',
            trailingText: 'v2.1.0',
            onTap: () => context.push(AppRoutes.helpReportAbout),
          ),
          const SizedBox(height: 16),

          _ProfileNavRow(
            icon: Icons.logout_rounded,
            label: 'Log out',
            isDestructive: true,
            onTap: () => context.go(AppRoutes.login),
          ),
        ],
      ),
    );
  }
}

class _ProfileNavRow extends StatelessWidget {
  const _ProfileNavRow({
    required this.icon,
    required this.label,
    this.trailingText,
    this.isDestructive = false,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String? trailingText;
  final bool isDestructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final fg = isDestructive ? const Color(0xFFFF7A7E) : glass.textPrimary;

    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: fg),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ),
          if (trailingText != null) ...[
            Text(
              trailingText!,
              style: TextStyle(
                fontSize: 12,
                color: glass.textMuted,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: isDestructive ? fg : glass.iconMuted,
          ),
        ],
      ),
    );
  }
}
