import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Frosted pill chip for skills, filters, and tags (e.g. `C#`, `.NET 8`, `Azure`).
class GlassChip extends StatelessWidget {
  const GlassChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.leading,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    final child = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: selected
            ? glass.accent.withValues(alpha: glass.isDark ? 0.35 : 0.16)
            : glass.glassInnerFill,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected ? glass.accent : glass.borderSpecular,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: selected
                  ? (glass.isDark ? Colors.white : glass.textAccent)
                  : glass.textPrimary,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return child;
    return GestureDetector(onTap: onTap, child: child);
  }
}
