import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Placeholder screen for Phase 2 Job Matches tab.
class JobsPlaceholderScreen extends StatelessWidget {
  const JobsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.work_outline_rounded, color: glass.textAccent, size: 28),
          const SizedBox(height: 12),
          Text(
            'Job Matches (12)',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Live matched jobs, details, and AI tailoring arrive in Phase 2.',
            style: TextStyle(fontSize: 14, color: glass.textSecondary),
          ),
        ],
      ),
    );
  }
}
