import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Ambient gradient scaffold with subtle radial glow blobs for the
/// Liquid Glass aesthetic across Dark, Light, and Blue Glass themes.
class GlassScaffold extends StatelessWidget {
  const GlassScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.extendBodyBehindAppBar = false,
    this.resizeToAvoidBottomInset = true,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final bool extendBodyBehindAppBar;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: glass.bgBottom,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              glass.bgTopLeft,
              glass.bgMiddle,
              glass.bgBottom,
            ],
            stops: const [0.0, 0.48, 1.0],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Soft top-right radial glow blob
            Positioned(
              top: -120,
              right: -90,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: 340,
                  height: 340,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        glass.glowTopRight,
                        glass.glowTopRight.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Subtle bottom-left ambient glow blob
            Positioned(
              bottom: -140,
              left: -100,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        glass.glowBottomLeft,
                        glass.glowBottomLeft.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Screen content
            body,
          ],
        ),
      ),
    );
  }
}
