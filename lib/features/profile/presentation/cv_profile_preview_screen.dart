import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 08 — Parsed CV Profile Preview Screen.
///
/// Matches `08 CV Profile Preview.png`, `08 CV Profile Preview · Light.png`,
/// and `08 CV Profile Preview · Blue Glass.png`.
class CvProfilePreviewScreen extends ConsumerWidget {
  const CvProfilePreviewScreen({super.key});

  Future<void> _replaceCv(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx', 'txt', 'md', 'png', 'jpg', 'jpeg', 'webp'],
    );
    if (result != null && result.files.isNotEmpty) {
      final file = result.files.single;
      ref.read(userProfileProvider.notifier).setCvFile(
            fileName: file.name,
            filePath: file.path,
          );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Replaced CV with ${file.name}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final profile = ref.watch(userProfileProvider);
    final cv = ref.watch(cvProfileProvider);

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      Text(
                        'PARSED FROM YOUR CV',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.4,
                          color: glass.textAccent,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'CV profile preview',
                        style: TextStyle(
                          fontSize: 31,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.6,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Review the details before you search.',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: glass.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // User summary card
                      GlassCard(
                        borderRadius: 22,
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: glass.accent.withValues(alpha: 0.35),
                                border: Border.all(
                                  color: glass.borderSpecular,
                                  width: 2,
                                ),
                                image: profile.avatarPath != null &&
                                        File(profile.avatarPath!).existsSync()
                                    ? DecorationImage(
                                        image: FileImage(File(profile.avatarPath!)),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: profile.avatarPath == null
                                  ? const Center(
                                      child: Icon(
                                        Icons.person_rounded,
                                        size: 32,
                                        color: Colors.white,
                                      ),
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
                      const SizedBox(height: 20),

                      Text(
                        'Experience',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),

                      ...cv.experiences.map(
                        (exp) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GlassCard(
                            borderRadius: 18,
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: glass.glassInnerFill,
                                    borderRadius: BorderRadius.circular(11),
                                    border: Border.all(
                                      color: glass.borderSpecular,
                                      width: 1,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.description_outlined,
                                    size: 18,
                                    color: glass.textSecondary,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        exp.role,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: glass.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${exp.company} · ${exp.period}',
                                        style: TextStyle(
                                          fontSize: 12.8,
                                          color: glass.textSecondary,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        exp.summary,
                                        style: TextStyle(
                                          fontSize: 12.8,
                                          color: glass.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Text(
                        'Skills',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: cv.skills
                            .map((skill) => GlassChip(label: skill))
                            .toList(),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        'Education',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cv.education,
                        style: TextStyle(
                          fontSize: 14,
                          color: glass.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Bottom action buttons
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      label: 'Edit Profile',
                      variant: GlassButtonVariant.secondary,
                      height: 48,
                      onPressed: () => context.push(AppRoutes.profileSetup),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GlassButton(
                      label: 'Replace CV',
                      variant: GlassButtonVariant.secondary,
                      height: 48,
                      onPressed: () => _replaceCv(context, ref),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GlassButton(
                label: 'Start Finding Jobs',
                showArrow: true,
                onPressed: () {
                  ref.read(userProfileProvider.notifier).markJobsStarted();
                  context.go(AppRoutes.home);
                },
              ),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}
