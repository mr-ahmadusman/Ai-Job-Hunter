import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 01 — Animated Liquid Glass Splash Screen.
///
/// Matches `01 Splash.png`, `01 Splash · Light.png`, and `01 Splash · Blue Glass.png`.
/// Auto-navigates to [AppRoutes.getStarted] once the progress bar finishes.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _progressController;
  late final AnimationController _glowController;
  late final Animation<double> _logoScale;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    _logoScale = CurvedAnimation(
      parent: _progressController,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
    );

    _navTimer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.go(AppRoutes.getStarted);
      }
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _progressController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassScaffold(
      appBar: const GlassAppBar(title: 'Job Hunter'),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 3),

              // Animated liquid glass briefcase logo with breathing glow
              AnimatedBuilder(
                animation: Listenable.merge([_glowController, _logoScale]),
                builder: (context, child) {
                  final glow = 0.25 + (_glowController.value * 0.25);
                  return Transform.scale(
                    scale: 0.85 + (_logoScale.value * 0.15),
                    child: Container(
                      width: 128,
                      height: 128,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: glass.accent.withValues(alpha: glow),
                            blurRadius: 48,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: child,
                    ),
                  );
                },
                child: GlassCard(
                  borderRadius: 34,
                  strong: true,
                  padding: EdgeInsets.zero,
                  child: Center(
                    child: BriefcaseSparkleIcon(
                      size: 56,
                      color: glass.isDark ? Colors.white : Colors.white.withValues(alpha: 0.95),
                      strokeWidth: 2.6,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Text(
                'Job Hunter',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.8,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'AI Job Search & Tailored CV',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: glass.textSecondary,
                ),
              ),

              const SizedBox(height: 22),

              // Source icons row (Job boards + Career pages)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.web_asset_outlined,
                    size: 18,
                    color: glass.textSecondary.withValues(alpha: 0.85),
                  ),
                  const SizedBox(width: 14),
                  Icon(
                    Icons.work_outline_rounded,
                    size: 18,
                    color: glass.textSecondary.withValues(alpha: 0.85),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Smooth progress bar
              AnimatedBuilder(
                animation: _progressController,
                builder: (context, _) {
                  return Container(
                    width: 112,
                    height: 4,
                    decoration: BoxDecoration(
                      color: glass.progressTrack,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: CurvedAnimation(
                        parent: _progressController,
                        curve: Curves.easeInOutCubic,
                      ).value.clamp(0.18, 1.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: glass.progressFill,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const Spacer(flex: 3),

              Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Text(
                  'VERSION 2.1.0',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: glass.textSecondary.withValues(alpha: 0.8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
