import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Floating frosted Liquid Glass bottom navigation bar with 5 tabs:
/// Home, Filter, Jobs (with count badge), Activity (with live pulsing dot),
/// and Profile.
class GlassBottomNav extends StatefulWidget {
  const GlassBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.jobsBadgeCount = 12,
    this.showActivityLiveDot = true,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int jobsBadgeCount;
  final bool showActivityLiveDot;

  @override
  State<GlassBottomNav> createState() => _GlassBottomNavState();
}

class _GlassBottomNavState extends State<GlassBottomNav>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  static const _tabs = [
    _NavTabData(label: 'Home', icon: Icons.home_outlined),
    _NavTabData(label: 'Filter', icon: Icons.tune_rounded),
    _NavTabData(label: 'Jobs', icon: Icons.work_outline_rounded),
    _NavTabData(label: 'Activity', icon: Icons.show_chart_rounded),
    _NavTabData(label: 'Profile', icon: Icons.person_outline_rounded),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 66,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(33),
            boxShadow: [
              BoxShadow(
                color: glass.cardShadow,
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(33),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: glass.navBg,
                  borderRadius: BorderRadius.circular(33),
                  border: Border.all(color: glass.borderSpecular, width: 1),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final tabWidth = constraints.maxWidth / _tabs.length;

                    return Stack(
                      children: [
                        // Smooth animated active pill indicator
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                          left: widget.currentIndex * tabWidth,
                          top: 0,
                          bottom: 0,
                          width: tabWidth,
                          child: Container(
                            decoration: BoxDecoration(
                              color: glass.navActivePill,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: Colors.white.withValues(
                                  alpha: glass.isDark ? 0.14 : 0.65,
                                ),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                        // Tab items
                        Row(
                          children: List.generate(_tabs.length, (index) {
                            final tab = _tabs[index];
                            final selected = index == widget.currentIndex;
                            final color = selected
                                ? glass.navActiveIcon
                                : glass.navInactiveIcon;

                            return Expanded(
                              child: GestureDetector(
                                onTap: () => widget.onTap(index),
                                behavior: HitTestBehavior.opaque,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Icon(tab.icon, size: 22, color: color),
                                        if (index == 2 &&
                                            widget.jobsBadgeCount > 0)
                                          Positioned(
                                            top: -6,
                                            right: -14,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 5.5,
                                                vertical: 1.5,
                                              ),
                                              decoration: BoxDecoration(
                                                color: glass.badgeBg,
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                '${widget.jobsBadgeCount}',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                  color: glass.badgeText,
                                                  height: 1.1,
                                                ),
                                              ),
                                            ),
                                          ),
                                        if (index == 3 &&
                                            widget.showActivityLiveDot)
                                          Positioned(
                                            top: -3,
                                            right: -6,
                                            child: FadeTransition(
                                              opacity: Tween<double>(
                                                begin: 0.4,
                                                end: 1.0,
                                              ).animate(_pulseController),
                                              child: Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: glass.liveGreen,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      tab.label,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: selected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: color,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTabData {
  const _NavTabData({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
