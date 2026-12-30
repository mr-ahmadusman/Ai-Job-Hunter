import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Placeholder screen for Phase 2 Filter Preferences tab.
class FilterPlaceholderScreen extends StatelessWidget {
  const FilterPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.tune_rounded, color: glass.textAccent, size: 28),
          const SizedBox(height: 12),
          Text(
            'Filter Preferences',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Search filters and role preferences will be built in Phase 2.',
            style: TextStyle(fontSize: 14, color: glass.textSecondary),
          ),
        ],
      ),
    );
  }
}
