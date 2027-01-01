import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/phase3_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 16 — Live Activity Workspace (Activity Tab).
///
/// Matches `Activity.png`, `Activity · Light.png`, and `Activity · Blue Glass.png`,
/// extended with elapsed timer, Stop button, source badges, summary stats,
/// generated PDF chips, and Clear log.
class ActivityWorkspaceScreen extends ConsumerStatefulWidget {
  const ActivityWorkspaceScreen({super.key});

  @override
  ConsumerState<ActivityWorkspaceScreen> createState() =>
      _ActivityWorkspaceScreenState();
}

class _ActivityWorkspaceScreenState
    extends ConsumerState<ActivityWorkspaceScreen> {
  Timer? _timer;
  int _elapsedSeconds = 84;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final scanning = ref.read(activityWorkspaceProvider).isScanning;
      if (mounted && scanning) {
        setState(() => _elapsedSeconds++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatElapsed(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final state = ref.watch(activityWorkspaceProvider);
    final notifier = ref.read(activityWorkspaceProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 108),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LIVE WORKSPACE',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.4,
                        color: glass.textAccent,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Activity',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.6,
                        color: glass.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Review what Job Hunter has scanned or drafted.',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: glass.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (state.isScanning)
                GestureDetector(
                  onTap: () {
                    notifier.stopScan();
                    showGlassToast(
                      context,
                      'Live scan stopped.',
                      type: GlassToastType.warning,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x2EFF5A5F),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: const Color(0x88FF5A5F),
                        width: 1,
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.stop_circle_outlined,
                          size: 16,
                          color: Color(0xFFFF7A7E),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Stop',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFF7A7E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Live elapsed timer pill when scanning
          if (state.isScanning) ...[
            GlassCard(
              borderRadius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: glass.liveGreen,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Active scan running · 14 / 19 sources',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: glass.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    _formatElapsed(_elapsedSeconds),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: glass.liveGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Primary Figma log card (Scan in progress, 12 matches found, Profile ready)
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.all(18),
            child: state.logs.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Column(
                        children: [
                          Text(
                            'Activity log is empty.',
                            style: TextStyle(
                              fontSize: 14,
                              color: glass.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: () {
                              setState(() => _elapsedSeconds = 0);
                              notifier.restartScan();
                            },
                            child: Text(
                              'Start new scan',
                              style: TextStyle(
                                color: glass.textAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    children: List.generate(state.logs.length, (i) {
                      final entry = state.logs[i];
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: i == state.logs.length - 1 ? 0 : 16,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: entry.isLive
                                      ? glass.liveGreen
                                      : glass.liveGreen.withValues(alpha: 0.78),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.title,
                                    style: TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w600,
                                      color: glass.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    entry.subtitle,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: glass.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
          ),
          const SizedBox(height: 14),

          // Run Summary stats card
          GlassCard(
            borderRadius: 20,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RUN SUMMARY',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.3,
                    color: glass.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _SummaryStat(value: '14/19', label: 'Sites'),
                    _SummaryStat(value: '12', label: 'Matches'),
                    _SummaryStat(value: '2', label: 'Drafts PDF'),
                    _SummaryStat(value: '6', label: 'AI calls'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Source-by-source scan status badges
          Text(
            'Source status',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          GlassCard(
            borderRadius: 20,
            padding: const EdgeInsets.all(14),
            child: Column(
              children: state.sources.map((src) {
                final isScanning = src.status == 'Scanning';
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          src.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: glass.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        '${src.matches} found',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: glass.textMuted,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GlassBadge(
                        label: src.status,
                        showPulseDot: isScanning,
                        dotColor: glass.liveGreen,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Generated PDF chips
          if (state.generatedPdfs.isNotEmpty) ...[
            Text(
              'Generated PDFs',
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
              children: state.generatedPdfs.map((pdf) {
                return GlassChip(
                  label: pdf,
                  leading: Icon(
                    Icons.picture_as_pdf_outlined,
                    size: 15,
                    color: glass.textAccent,
                  ),
                  onTap: () => context.push('${AppRoutes.cvCoverPreview}?tab=0'),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],

          // Clear log action
          GlassButton(
            label: 'Clear log',
            variant: GlassButtonVariant.secondary,
            height: 46,
            leading: Icon(
              Icons.delete_outline_rounded,
              size: 18,
              color: glass.textPrimary,
            ),
            onPressed: () {
              notifier.clearLog();
              showGlassToast(
                context,
                'Activity log cleared.',
                type: GlassToastType.info,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: glass.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: glass.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
