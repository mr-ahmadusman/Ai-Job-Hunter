import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import '../theme/app_theme_colors.dart';
import 'glass_button.dart';

/// Frosted Liquid Glass Workspace Menu matching `Workspace menu · Dark/Light/Blue Glass.png`.
Future<void> showWorkspaceMenuSheet(
  BuildContext context, {
  required VoidCallback onSelectProfile,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    builder: (ctx) {
      final glass = ctx.glass;
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: glass.isDark
                        ? const Color(0xCC2C2650)
                        : const Color(0xE6FFFFFF),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: glass.borderSpecular, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: glass.cardShadow,
                        blurRadius: 32,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Workspace menu',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GlassButton(
                        label: 'Tailor a custom job',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          context.push(AppRoutes.tailorCustomJob);
                        },
                      ),
                      const SizedBox(height: 10),
                      GlassButton(
                        label: 'AI engine',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          context.push(AppRoutes.aiEngine);
                        },
                      ),
                      const SizedBox(height: 10),
                      GlassButton(
                        label: 'My profile',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          onSelectProfile();
                        },
                      ),
                      const SizedBox(height: 10),
                      GlassButton(
                        label: 'Settings & Limits',
                        variant: GlassButtonVariant.secondary,
                        height: 48,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          context.push(AppRoutes.settingsLimits);
                        },
                      ),
                      const SizedBox(height: 10),
                      GlassButton(
                        label: 'Close menu',
                        height: 48,
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
