import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

enum GlassButtonVariant { primary, secondary }

/// Pill-shaped Liquid Glass button supporting primary gradient fill
/// and secondary frosted glass fill.
class GlassButton extends StatefulWidget {
  const GlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = GlassButtonVariant.primary,
    this.showArrow = false,
    this.leading,
    this.height = 54,
    this.isLoading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final GlassButtonVariant variant;
  final bool showArrow;
  final Widget? leading;
  final double height;
  final bool isLoading;
  final bool expand;

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final isPrimary = widget.variant == GlassButtonVariant.primary;
    final enabled = widget.onPressed != null && !widget.isLoading;

    final contentColor = isPrimary ? glass.onPrimary : glass.textPrimary;

    final inner = Center(
      child: widget.isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: contentColor,
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.leading != null) ...[
                  widget.leading!,
                  const SizedBox(width: 10),
                ],
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: contentColor,
                    letterSpacing: 0.1,
                  ),
                ),
                if (widget.showArrow) ...[
                  const SizedBox(width: 10),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: contentColor,
                  ),
                ],
              ],
            ),
    );

    Widget button;
    if (isPrimary) {
      button = Container(
        height: widget.height,
        width: widget.expand ? double.infinity : null,
        padding: widget.expand
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.height / 2),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              glass.primaryGradientStart,
              glass.primaryGradientEnd,
            ],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: glass.isDark ? 0.22 : 0.18),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: glass.primaryShadow,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: inner,
      );
    } else {
      button = ClipRRect(
        borderRadius: BorderRadius.circular(widget.height / 2),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: glass.blurSigma,
            sigmaY: glass.blurSigma,
          ),
          child: Container(
            height: widget.height,
            width: widget.expand ? double.infinity : null,
            padding: widget.expand
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: glass.glassFill,
              borderRadius: BorderRadius.circular(widget.height / 2),
              border: Border.all(color: glass.borderSpecular, width: 1),
            ),
            child: inner,
          ),
        ),
      );
    }

    return AnimatedScale(
      scale: _pressed && enabled ? 0.975 : 1.0,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOutCubic,
      child: Opacity(
        opacity: enabled ? 1.0 : 0.55,
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled
              ? (_) {
                  setState(() => _pressed = false);
                  widget.onPressed?.call();
                }
              : null,
          onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
          child: button,
        ),
      ),
    );
  }
}
