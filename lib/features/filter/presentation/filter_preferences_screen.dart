import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 10 — Filter Preferences ("What to look for").
///
/// Matches `10 Filter Preferences.png`, `Light`, and `Blue Glass`.
class FilterPreferencesScreen extends ConsumerWidget {
  const FilterPreferencesScreen({super.key});

  static const _jobTypeOptions = ['Full-time', 'Contract', 'Part-time'];
  static const _workTypeOptions = ['Remote', 'Hybrid', 'On-site'];
  static const _countryOptions = ['Pakistan', 'South Asia', 'UAE', 'UK'];
  static const _openToOptions = ['Worldwide', 'EMEA', 'South Asia', 'North America'];

  Future<void> _showAddChipDialog(
    BuildContext context, {
    required String title,
    required ValueChanged<String> onAdd,
  }) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final glass = ctx.glass;
        return AlertDialog(
          backgroundColor:
              glass.isDark ? const Color(0xFF28234E) : Colors.white,
          title: Text(title, style: TextStyle(color: glass.textPrimary)),
          content: TextField(
            controller: controller,
            autofocus: true,
            style: TextStyle(color: glass.textPrimary),
            decoration: InputDecoration(
              hintText: 'Enter value',
              hintStyle: TextStyle(color: glass.textMuted),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(controller.text),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (result != null && result.trim().isNotEmpty) {
      onAdd(result.trim());
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final glass = context.glass;
    final prefs = ref.watch(filterPreferencesProvider);
    final notifier = ref.read(filterPreferencesProvider.notifier);

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 175),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SEARCH PREFERENCES',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'What to look for',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Choose roles, keywords, and locations to scan.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                'Job type',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _jobTypeOptions.map((type) {
                  final selected = prefs.jobTypes.contains(type);
                  return GlassChip(
                    label: type,
                    selected: selected,
                    leading: selected
                        ? Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: glass.isDark ? Colors.white : glass.textAccent,
                          )
                        : null,
                    onTap: () => notifier.toggleJobType(type),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // Keywords / Title only / Exclude card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Keywords',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: glass.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => _showAddChipDialog(
                            context,
                            title: 'Add keyword',
                            onAdd: notifier.addKeyword,
                          ),
                          child: Text(
                            '+ Add',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: glass.textAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: prefs.keywords.map((kw) {
                        return GlassChip(
                          label: kw,
                          selected: true,
                          leading: Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: glass.isDark ? Colors.white : glass.textAccent,
                          ),
                          onTap: () => notifier.removeKeyword(kw),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Title only',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        GlassSwitch(
                          value: prefs.titleOnly,
                          onChanged: notifier.setTitleOnly,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Divider(color: glass.dividerColor, height: 1),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          'Exclude',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: glass.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => _showAddChipDialog(
                            context,
                            title: 'Exclude keyword',
                            onAdd: notifier.addExclude,
                          ),
                          child: Text(
                            '+ Add',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: glass.textAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: prefs.excludes.map((ex) {
                        return GlassChip(
                          label: ex,
                          selected: true,
                          leading: Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: glass.isDark ? Colors.white : glass.textAccent,
                          ),
                          onTap: () => notifier.removeExclude(ex),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Work type / Open to / Country card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Work type',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: glass.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _workTypeOptions.map((wt) {
                        final selected = prefs.workTypes.contains(wt);
                        return GlassChip(
                          label: wt,
                          selected: selected,
                          leading: selected
                              ? Icon(
                                  Icons.check_rounded,
                                  size: 14,
                                  color: glass.isDark
                                      ? Colors.white
                                      : glass.textAccent,
                                )
                              : null,
                          onTap: () => notifier.toggleWorkType(wt),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Open to',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: prefs.openTo,
                            dropdownColor: glass.isDark
                                ? const Color(0xFF28234E)
                                : Colors.white,
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: glass.textSecondary,
                            ),
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                              color: glass.textPrimary,
                            ),
                            items: _openToOptions
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) notifier.setOpenTo(v);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _countryOptions.map((c) {
                        final selected = prefs.countries.contains(c);
                        return GlassChip(
                          label: c,
                          selected: selected,
                          leading: selected
                              ? Icon(
                                  Icons.check_rounded,
                                  size: 14,
                                  color: glass.isDark
                                      ? Colors.white
                                      : glass.textAccent,
                                )
                              : null,
                          onTap: () => notifier.toggleCountry(c),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Visa sponsorship / Max age stepper / Search Google too card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Visa sponsorship',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        GlassSwitch(
                          value: prefs.visaSponsorship,
                          onChanged: notifier.setVisaSponsorship,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Max age',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        Row(
                          children: [
                            _StepperCircleButton(
                              icon: Icons.remove_rounded,
                              onTap: notifier.decrementMaxAge,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              child: Text(
                                '${prefs.maxAgeDays} days',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: glass.textPrimary,
                                ),
                              ),
                            ),
                            _StepperCircleButton(
                              icon: Icons.add_rounded,
                              onTap: notifier.incrementMaxAge,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Search Google too',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                        ),
                        GlassSwitch(
                          value: prefs.searchGoogleToo,
                          onChanged: notifier.setSearchGoogleToo,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Sticky Save & Search CTA above floating bottom nav
        Positioned(
          left: 20,
          right: 20,
          bottom: 94,
          child: GlassButton(
            label: 'Save & Search',
            leading: const Icon(
              Icons.search_rounded,
              size: 18,
              color: Colors.white,
            ),
            onPressed: () {
              ref.read(activeTabProvider.notifier).state = 2;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Filters saved! Showing matching jobs.'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _StepperCircleButton extends StatelessWidget {
  const _StepperCircleButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: glass.inputFill,
          border: Border.all(color: glass.borderSpecular, width: 1),
        ),
        child: Icon(icon, size: 17, color: glass.textPrimary),
      ),
    );
  }
}
