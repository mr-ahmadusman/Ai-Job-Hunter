import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/widgets/widgets.dart';

/// Glass preview card for Onboarding Page 01: Find jobs in more places.
class SourcesPreviewCard extends StatelessWidget {
  const SourcesPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassCard(
      borderRadius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(Icons.search_rounded, size: 16, color: glass.textAccent),
              const SizedBox(width: 8),
              Text(
                'SEARCH SOURCES',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  color: glass.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: GlassCard(
                  inner: true,
                  borderRadius: 18,
                  padding: const EdgeInsets.all(16),
                  height: 114,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.web_asset_outlined,
                        size: 30,
                        color: glass.textPrimary,
                      ),
                      Text(
                        'Job boards',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: glass.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GlassCard(
                  inner: true,
                  borderRadius: 18,
                  padding: const EdgeInsets.all(16),
                  height: 114,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.work_outline_rounded,
                        size: 30,
                        color: glass.textPrimary,
                      ),
                      Text(
                        'Company career pages',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.25,
                          color: glass.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.check_rounded, size: 16, color: glass.textSecondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'One search across every source',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: glass.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Glass preview card for Onboarding Page 02: Tailor your CV to the role.
class TailoredCvPreviewCard extends StatelessWidget {
  const TailoredCvPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassCard(
      borderRadius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_outlined, size: 17, color: glass.textAccent),
              const SizedBox(width: 8),
              Text(
                'BUILT-IN AI',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  color: glass.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GlassCard(
            inner: true,
            borderRadius: 18,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 18,
                      color: glass.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Jane Doe · Full-Stack .NET',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: glass.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Experience and skills, reordered for the role.',
                  style: TextStyle(
                    fontSize: 13,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Divider(color: glass.dividerColor, height: 1),
                const SizedBox(height: 12),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(label: 'C#'),
                    GlassChip(label: '.NET'),
                    GlassChip(label: 'Azure'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Glass preview card for Onboarding Page 03: Review and send with confidence.
class EmailDraftPreviewCard extends StatelessWidget {
  const EmailDraftPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassCard(
      borderRadius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(Icons.mail_outline_rounded, size: 17, color: glass.textAccent),
              const SizedBox(width: 8),
              Text(
                'APPLICATION DRAFT',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  color: glass.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GlassCard(
            inner: true,
            borderRadius: 18,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'To: Hiring team',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Divider(color: glass.dividerColor, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Application: Full-Stack .NET',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: glass.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Hi team, I'd love to apply for the Full-Stack .NET role...",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: glass.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
