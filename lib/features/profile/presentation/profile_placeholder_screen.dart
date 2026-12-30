import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Placeholder screen for Phase 2 Profile tab.
class ProfilePlaceholderScreen extends ConsumerWidget {
  const ProfilePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final profile = ref.watch(userProfileProvider);

    return GlassCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.person_outline_rounded, color: glass.textAccent, size: 28),
          const SizedBox(height: 12),
          Text(
            profile.name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            profile.email,
            style: TextStyle(fontSize: 14, color: glass.textSecondary),
          ),
          const SizedBox(height: 16),
          GlassButton(
            label: 'Edit Profile',
            variant: GlassButtonVariant.secondary,
            height: 46,
            onPressed: () => context.push(AppRoutes.profileSetup),
          ),
        ],
      ),
    );
  }
}
