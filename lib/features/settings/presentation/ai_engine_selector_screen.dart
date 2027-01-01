import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/ai_engine.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 11 — Managed Backend AI Engine Selector (NO API keys).
///
/// Matches `11 AI Engine Selector.png`, `Light`, and `Blue Glass`.
class AiEngineSelectorScreen extends ConsumerWidget {
  const AiEngineSelectorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final selectedEngine = ref.watch(aiEngineProvider);

    return GlassScaffold(
      appBar: const GlassAppBar(
        title: 'Job Hunter',
        showWorkspaceChrome: true,
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: GlassBottomNav(
        currentIndex: 0,
        onTap: (index) {
          ref.read(activeTabProvider.notifier).state = index;
          context.pop();
        },
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MANAGED BACKEND',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'AI engine',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Choose how Job Hunter drafts your applications.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 20),

              ...AiEngineOption.all.map((engine) {
                final isSelected = engine.id == selectedEngine;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    borderRadius: 20,
                    strong: isSelected,
                    borderColor: isSelected
                        ? glass.accent.withValues(alpha: 0.75)
                        : glass.borderSpecular,
                    padding: const EdgeInsets.all(16),
                    onTap: () {
                      ref.read(aiEngineProvider.notifier).state = engine.id;
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              engine.id == AiEngineId.auto
                                  ? Icons.auto_awesome_outlined
                                  : Icons.bolt_rounded,
                              size: 20,
                              color: isSelected
                                  ? glass.textAccent
                                  : glass.textPrimary,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                engine.name,
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w600,
                                  color: glass.textPrimary,
                                ),
                              ),
                            ),
                            GlassBadge(
                              label: 'Online',
                              showPulseDot: true,
                              dotColor: glass.liveGreen,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          engine.description,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: glass.textSecondary,
                          ),
                        ),
                        if (isSelected) ...[
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(
                                Icons.check_rounded,
                                size: 15,
                                color: glass.textAccent,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'Selected',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: glass.textAccent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 4),
              Text(
                "AI runs on Job Hunter's servers. No setup is needed.",
                style: TextStyle(
                  fontSize: 13,
                  color: glass.textSecondary,
                ),
              ),

              const Spacer(),
              GlassButton(
                label: 'Done',
                leading: const Icon(
                  Icons.check_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                onPressed: () => context.pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
