import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 06 — Profile Setup with Avatar Picker, Dropdowns, and CV Upload.
///
/// Matches `06 Profile Setup.png`, `06 Profile Setup · Light.png`, and `06 Profile Setup · Blue Glass.png`.
class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  static const _countries = [
    'Canada',
    'United States',
    'United Kingdom',
    'Pakistan',
    'Germany',
    'Australia',
  ];

  static const _experienceOptions = [
    '0–1 years',
    '2 years',
    '3 years',
    '4 years',
    '5 years',
    '6 years',
    '7–10 years',
    '10+ years',
  ];

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late String _country;
  late String _yearsExperience;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(userProfileProvider);
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _phoneController = TextEditingController(text: profile.phone);
    _country = _countries.contains(profile.country)
        ? profile.country
        : _countries.first;
    _yearsExperience = _experienceOptions.contains(profile.yearsExperience)
        ? profile.yearsExperience
        : '6 years';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    );
    if (result != null && result.files.single.path != null) {
      ref.read(userProfileProvider.notifier).setAvatar(
            result.files.single.path!,
          );
    }
  }

  Future<void> _pickCv() async {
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
    }
  }

  void _continue() {
    ref.read(userProfileProvider.notifier).updateProfileDetails(
          name: _nameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          country: _country,
          yearsExperience: _yearsExperience,
        );
    context.push(AppRoutes.quickStart);
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final profile = ref.watch(userProfileProvider);

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Text(
                'YOUR PROFILE',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Set up your profile',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Tell us about yourself and upload your CV.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 18),

              // Avatar upload picker row
              GestureDetector(
                onTap: _pickAvatar,
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: glass.glassFillStrong,
                        border: Border.all(
                          color: glass.borderSpecular,
                          width: 1.2,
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
                          ? Icon(
                              Icons.photo_camera_outlined,
                              size: 22,
                              color: glass.textPrimary,
                            )
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.avatarPath == null
                              ? 'Add a profile photo'
                              : 'Change profile photo',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Optional',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: glass.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              GlassTextField(
                label: 'Name',
                hint: 'Jane Doe',
                controller: _nameController,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              GlassTextField(
                label: 'Email',
                hint: 'jane@example.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              GlassTextField(
                label: 'Phone',
                hint: '+1 (416) 555-0142',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 12),

              // Country & Years exp. dropdown row
              Row(
                children: [
                  Expanded(
                    child: _GlassDropdownField(
                      label: 'Country',
                      value: _country,
                      items: _countries,
                      onChanged: (v) {
                        if (v != null) setState(() => _country = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _GlassDropdownField(
                      label: 'Years exp.',
                      value: _yearsExperience,
                      items: _experienceOptions,
                      onChanged: (v) {
                        if (v != null) setState(() => _yearsExperience = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Dashed frosted CV upload dropzone
              _DashedGlassDropzone(
                fileName: profile.cvFileName,
                onTap: _pickCv,
              ),
              const SizedBox(height: 24),

              GlassButton(
                label: 'Continue',
                showArrow: true,
                onPressed: _continue,
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassDropdownField extends StatelessWidget {
  const _GlassDropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 7),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: glass.textSecondary,
            ),
          ),
        ),
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: glass.inputFill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: glass.borderSpecular, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: glass.isDark
                  ? const Color(0xFF28234E)
                  : Colors.white,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: glass.iconMuted,
              ),
              style: TextStyle(
                fontSize: 14.5,
                color: glass.textPrimary,
                fontWeight: FontWeight.w400,
              ),
              items: items
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(item, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedGlassDropzone extends StatelessWidget {
  const _DashedGlassDropzone({
    required this.fileName,
    required this.onTap,
  });

  final String? fileName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: glass.borderSpecular,
          radius: 18,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: glass.glassFill,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: glass.glassInnerFill,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: glass.borderSpecular, width: 1),
                ),
                child: Icon(
                  fileName != null
                      ? Icons.description_outlined
                      : Icons.upload_rounded,
                  size: 20,
                  color: fileName != null ? glass.liveGreen : glass.textPrimary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fileName ?? 'Upload your CV',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: glass.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      fileName != null
                          ? 'Tap to replace CV file'
                          : 'PDF, DOCX, TXT or image',
                      style: TextStyle(
                        fontSize: 12.5,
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
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      const dashLength = 6.0;
      const gapLength = 5.0;
      while (distance < metric.length) {
        final end = (distance + dashLength).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
