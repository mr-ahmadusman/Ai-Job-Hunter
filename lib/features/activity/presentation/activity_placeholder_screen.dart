import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Placeholder screen for Phase 2 Activity tab.
class ActivityPlaceholderScreen extends StatelessWidget {
  const ActivityPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.show_chart_rounded, color: glass.liveGreen, size: 28),
          const SizedBox(height: 12),
          Text(
            'Live Activity',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Auto-run job search logs and draft activity arrive in Phase 2.',
            style: TextStyle(fontSize: 14, color: glass.textSecondary),
          ),
        ],
      ),
    );
  }
}
