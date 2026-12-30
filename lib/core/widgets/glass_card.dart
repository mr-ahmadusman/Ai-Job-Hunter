import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Frosted Liquid Glass card with BackdropFilter blur (sigma 18),
/// 1px specular border, and soft ambient shadow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.margin,
    this.borderRadius = 24,
    this.strong = false,
    this.inner = false,
    this.onTap,
    this.borderColor,
    this.backgroundColor,
    this.width,
    this.height,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final bool strong;
  final bool inner;
  final VoidCallback? onTap;
  final Color? borderColor;
  final Color? backgroundColor;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final fill = backgroundColor ??
        (inner
            ? glass.glassInnerFill
            : strong
                ? glass.glassFillStrong
                : glass.glassFill);
    final border = borderColor ?? glass.borderSpecular;

    Widget card = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: glass.blurSigma,
          sigmaY: glass.blurSigma,
        ),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: border, width: 1.0),
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      card = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: card,
        ),
      );
    }

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: glass.cardShadow,
            blurRadius: glass.isDark ? 24 : 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: card,
    );
  }
}
