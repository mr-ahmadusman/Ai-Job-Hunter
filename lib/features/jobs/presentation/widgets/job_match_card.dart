import 'package:flutter/material.dart';

import '../../../../core/models/job_match.dart';
import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/widgets/widgets.dart';

/// Reusable Liquid Glass job match card used on Screen 09 (Home Dashboard)
/// and Screen 12 (Job Matches List).
class JobMatchCard extends StatelessWidget {
  const JobMatchCard({
    super.key,
    required this.job,
    required this.onTap,
  });

  final JobMatch job;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final isAmber = job.matchStrength == MatchStrength.partial ||
        job.status == JobMatchStatus.applyOnSite;
    final dotColor = isAmber
        ? (glass.isDark ? const Color(0xFFF5B841) : const Color(0xFFB47409))
        : glass.liveGreen;

    return GlassCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  job.company,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: glass.textSecondary,
                  ),
                ),
              ),
              GlassBadge(
                label: job.status.label,
                showPulseDot: true,
                dotColor: dotColor,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            job.role,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  job.compactMeta,
                  style: TextStyle(
                    fontSize: 13,
                    color: glass.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.description_outlined,
                size: 18,
                color: glass.iconMuted,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            job.postedAgo,
            style: TextStyle(
              fontSize: 12.5,
              color: glass.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
