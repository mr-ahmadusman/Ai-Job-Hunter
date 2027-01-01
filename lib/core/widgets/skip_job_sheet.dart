import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';
import 'glass_button.dart';

/// Frosted modal bottom sheet confirming that the user wants to skip a job.
Future<bool> showSkipJobConfirmationSheet(
  BuildContext context, {
  required String roleTitle,
  required String company,
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (ctx) {
      final glass = ctx.glass;
      return ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 26),
            decoration: BoxDecoration(
              color: glass.isDark
                  ? const Color(0xE6221D42)
                  : const Color(0xF2FFFFFF),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border(
                top: BorderSide(color: glass.borderSpecular, width: 1.2),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: glass.textMuted.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0x26FF6B6B),
                      border: Border.all(
                        color: const Color(0x66FF6B6B),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.skip_next_rounded,
                      color: Color(0xFFFF6B6B),
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Skip this role?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: glass.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Move "$roleTitle" at $company to Skipped. You can always view it in Application Tracker.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.8,
                      height: 1.45,
                      color: glass.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: GlassButton(
                          label: 'Cancel',
                          variant: GlassButtonVariant.secondary,
                          height: 48,
                          onPressed: () => Navigator.of(ctx).pop(false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlassButton(
                          label: 'Skip Job',
                          height: 48,
                          onPressed: () => Navigator.of(ctx).pop(true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
  return result ?? false;
}
