import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Placeholder screen for Phase 2 Settings view.
class SettingsPlaceholderScreen extends StatelessWidget {
  const SettingsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassScaffold(
      appBar: const GlassAppBar(title: 'Settings', showBack: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: GlassCard(
            child: Text(
              'Settings & theme preferences will expand here in Phase 2.',
              style: TextStyle(fontSize: 14.5, color: glass.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
