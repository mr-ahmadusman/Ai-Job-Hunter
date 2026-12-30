import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Frosted status pill badge with optional pulsing green live dot
/// (e.g. `Auto-run` in the Top App Bar).
class GlassBadge extends StatefulWidget {
  const GlassBadge({
    super.key,
    required this.label,
    this.showPulseDot = false,
    this.dotColor,
    this.backgroundColor,
    this.textColor,
  });

  final String label;
  final bool showPulseDot;
  final Color? dotColor;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  State<GlassBadge> createState() => _GlassBadgeState();
}

class _GlassBadgeState extends State<GlassBadge>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.showPulseDot) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1400),
      )..repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final dot = widget.dotColor ?? glass.liveGreen;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? glass.glassInnerFill,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: glass.borderSpecular, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showPulseDot) ...[
            FadeTransition(
              opacity: _controller != null
                  ? Tween<double>(begin: 0.45, end: 1.0).animate(_controller!)
                  : const AlwaysStoppedAnimation(1.0),
              child: Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dot,
                ),
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            widget.label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: widget.textColor ?? glass.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
