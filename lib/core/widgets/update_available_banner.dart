import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';
import 'glass_card.dart';

/// Dismissible Liquid Glass banner notifying users of app updates.
class UpdateAvailableBanner extends StatelessWidget {
  const UpdateAvailableBanner({
    super.key,
    required this.version,
    required this.onUpdate,
    this.onDismiss,
  });

  final String version;
  final VoidCallback onUpdate;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassCard(
      borderRadius: 18,
      strong: true,
      borderColor: glass.accent.withValues(alpha: 0.55),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: glass.accent.withValues(alpha: 0.22),
            ),
            child: Icon(
              Icons.system_update_rounded,
              size: 18,
              color: glass.textAccent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Update available ($version)',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
                Text(
                  'Faster scan sync & new career pages.',
                  style: TextStyle(
                    fontSize: 12,
                    color: glass.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onUpdate,
            child: Text(
              'Update',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: glass.textAccent,
              ),
            ),
          ),
          if (onDismiss != null)
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close_rounded,
                size: 18,
                color: glass.iconMuted,
              ),
            ),
        ],
      ),
    );
  }
}
