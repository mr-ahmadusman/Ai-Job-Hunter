import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 18 — Sources & Coverage.
class SourcesCoverageScreen extends StatefulWidget {
  const SourcesCoverageScreen({super.key});

  @override
  State<SourcesCoverageScreen> createState() => _SourcesCoverageScreenState();
}

class _SourcesCoverageScreenState extends State<SourcesCoverageScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _remoteBoards = [
    'Remotive',
    'WeWorkRemotely',
    'Wellfound',
    'RemoteOK',
    'Himalayas',
    'Working Nomads',
    'Jobspresso',
    'Arc.dev',
  ];

  static const _companies = [
    ('OpenAI', 'AI Research · San Francisco / Remote'),
    ('Stripe', 'Payments · Global Remote'),
    ('Spotify', 'Audio · EMEA / Hybrid'),
    ('Canva', 'Design · Sydney / Remote'),
    ('Cloudflare', 'Infrastructure · Worldwide'),
    ('Anthropic', 'AI Safety · San Francisco / Remote'),
    ('GitLab', 'DevSecOps · All-Remote'),
    ('Wise', 'Fintech · London / Remote'),
    ('Linear', 'Productivity · Europe / US'),
    ('Vercel', 'Cloud · Worldwide'),
    ('Northstar Labs', 'SaaS · .NET & React'),
    ('Maple Systems', 'Fintech APIs · Remote'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final filtered = _companies.where((c) {
      if (_query.isEmpty) return true;
      return c.$1.toLowerCase().contains(_query) ||
          c.$2.toLowerCase().contains(_query);
    }).toList();

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SEARCH COVERAGE',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Sources & Coverage',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'All job boards and company career pages scanned automatically.',
                style: TextStyle(
                  fontSize: 14,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 18),

              // 3 stat glass cards
              const Row(
                children: [
                  Expanded(
                    child: _CoverageStatCard(value: '19', label: 'job sites'),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child:
                        _CoverageStatCard(value: '152', label: 'career pages'),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child:
                        _CoverageStatCard(value: '17k+', label: 'open jobs'),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                'Remote job boards',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _remoteBoards
                    .map((board) => GlassChip(label: board))
                    .toList(),
              ),
              const SizedBox(height: 20),

              Text(
                'Company career pages',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              GlassTextField(
                hint: 'Search companies...',
                controller: _searchController,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 19,
                  color: glass.iconMuted,
                ),
                onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
              ),
              const SizedBox(height: 12),

              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Column(
                  children: List.generate(filtered.length, (i) {
                    final item = filtered[i];
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: glass.glassInnerFill,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: glass.borderSpecular,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    item.$1[0],
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: glass.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.$1,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w600,
                                        color: glass.textPrimary,
                                      ),
                                    ),
                                    Text(
                                      item.$2,
                                      style: TextStyle(
                                        fontSize: 12.2,
                                        color: glass.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GlassBadge(
                                label: 'Live',
                                showPulseDot: true,
                                dotColor: glass.liveGreen,
                              ),
                            ],
                          ),
                        ),
                        if (i != filtered.length - 1)
                          Divider(color: glass.dividerColor, height: 1),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoverageStatCard extends StatelessWidget {
  const _CoverageStatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5,
              color: glass.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
