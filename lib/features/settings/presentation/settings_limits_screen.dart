import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/state/phase3_providers.dart';
import '../../../core/state/theme_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/theme/app_theme_mode.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 20 — Settings & Run Limits.
///
/// NO API keys button or external account credentials.
class SettingsLimitsScreen extends ConsumerWidget {
  const SettingsLimitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final settings = ref.watch(settingsLimitsProvider);
    final notifier = ref.read(settingsLimitsProvider.notifier);
    final themeMode = ref.watch(themeModeProvider);
    final aiEngine = ref.watch(aiEngineProvider);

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
                'PREFERENCES',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Settings & Limits',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              // Theme segmented pill
              Text(
                'Appearance',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              GlassCard(
                borderRadius: 999,
                padding: const EdgeInsets.all(5),
                child: Row(
                  children: [
                    _ThemeSegment(
                      label: 'Dark Violet',
                      selected: themeMode == AppThemeMode.dark,
                      onTap: () => ref
                          .read(themeModeProvider.notifier)
                          .setTheme(AppThemeMode.dark),
                    ),
                    _ThemeSegment(
                      label: 'Light Lavender',
                      selected: themeMode == AppThemeMode.light,
                      onTap: () => ref
                          .read(themeModeProvider.notifier)
                          .setTheme(AppThemeMode.light),
                    ),
                    _ThemeSegment(
                      label: 'Blue Glass',
                      selected: themeMode == AppThemeMode.blue,
                      onTap: () => ref
                          .read(themeModeProvider.notifier)
                          .setTheme(AppThemeMode.blue),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // AI Engine link
              GlassCard(
                borderRadius: 18,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                onTap: () => context.push(AppRoutes.aiEngine),
                child: Row(
                  children: [
                    Icon(Icons.bolt_rounded, size: 20, color: glass.textAccent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI engine',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: glass.textPrimary,
                            ),
                          ),
                          Text(
                            'Managed backend · ${aiEngine.shortLabel} active',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: glass.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: glass.iconMuted,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Numeric steppers card
              Text(
                'Scan & Draft Limits',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _LimitStepperRow(
                      label: 'Min fit score',
                      value: '${settings.minFitScore}',
                      onDec: () =>
                          notifier.setMinFitScore(settings.minFitScore - 5),
                      onInc: () =>
                          notifier.setMinFitScore(settings.minFitScore + 5),
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _LimitStepperRow(
                      label: 'Max drafts/run',
                      value: '${settings.maxDraftsPerRun}',
                      onDec: () => notifier
                          .setMaxDraftsPerRun(settings.maxDraftsPerRun - 1),
                      onInc: () => notifier
                          .setMaxDraftsPerRun(settings.maxDraftsPerRun + 1),
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _LimitStepperRow(
                      label: 'Max drafts/day',
                      value: '${settings.maxDraftsPerDay}',
                      onDec: () => notifier
                          .setMaxDraftsPerDay(settings.maxDraftsPerDay - 1),
                      onInc: () => notifier
                          .setMaxDraftsPerDay(settings.maxDraftsPerDay + 1),
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _LimitStepperRow(
                      label: 'Max AI calls',
                      value: '${settings.maxAiCalls}',
                      onDec: () =>
                          notifier.setMaxAiCalls(settings.maxAiCalls - 1),
                      onInc: () =>
                          notifier.setMaxAiCalls(settings.maxAiCalls + 1),
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _LimitStepperRow(
                      label: 'Skip years',
                      value: '${settings.skipYears}',
                      onDec: () =>
                          notifier.setSkipYears(settings.skipYears - 1),
                      onInc: () =>
                          notifier.setSkipYears(settings.skipYears + 1),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Switches card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _SwitchRow(
                      label: 'Auto-run every 30 min',
                      value: settings.autoRunEvery30Min,
                      onChanged: notifier.setAutoRun,
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _SwitchRow(
                      label: 'Sounds',
                      value: settings.soundsEnabled,
                      onChanged: notifier.setSounds,
                    ),
                    Divider(color: glass.dividerColor, height: 22),
                    _SwitchRow(
                      label: 'Anonymous active user stats',
                      value: settings.anonymousStats,
                      onChanged: notifier.setAnonymousStats,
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

class _ThemeSegment extends StatelessWidget {
  const _ThemeSegment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: selected
                ? LinearGradient(
                    colors: [
                      glass.primaryGradientStart,
                      glass.primaryGradientEnd,
                    ],
                  )
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: selected ? glass.onPrimary : glass.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _LimitStepperRow extends StatelessWidget {
  const _LimitStepperRow({
    required this.label,
    required this.value,
    required this.onDec,
    required this.onInc,
  });

  final String label;
  final String value;
  final VoidCallback onDec;
  final VoidCallback onInc;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
            color: glass.textPrimary,
          ),
        ),
        Row(
          children: [
            _SmallCircleButton(icon: Icons.remove_rounded, onTap: onDec),
            SizedBox(
              width: 44,
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
            ),
            _SmallCircleButton(icon: Icons.add_rounded, onTap: onInc),
          ],
        ),
      ],
    );
  }
}

class _SmallCircleButton extends StatelessWidget {
  const _SmallCircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: glass.inputFill,
          border: Border.all(color: glass.borderSpecular, width: 1),
        ),
        child: Icon(icon, size: 16, color: glass.textPrimary),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              color: glass.textPrimary,
            ),
          ),
        ),
        GlassSwitch(value: value, onChanged: onChanged),
      ],
    );
  }
}
