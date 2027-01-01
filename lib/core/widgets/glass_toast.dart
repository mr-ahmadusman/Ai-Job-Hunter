import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// Visual variant for [showGlassToast].
enum GlassToastType { success, info, warning, error, copied }

/// Displays a sleek floating Liquid Glass toast overlay above the bottom nav.
void showGlassToast(
  BuildContext context,
  String message, {
  GlassToastType type = GlassToastType.info,
  Duration duration = const Duration(milliseconds: 2400),
}) {
  final overlay = Overlay.of(context);
  final glass = context.glass;

  final (IconData icon, Color accent) = switch (type) {
    GlassToastType.success => (Icons.check_circle_outline_rounded, glass.liveGreen),
    GlassToastType.info => (Icons.info_outline_rounded, glass.textAccent),
    GlassToastType.warning => (Icons.warning_amber_rounded, const Color(0xFFF5B841)),
    GlassToastType.error => (Icons.error_outline_rounded, const Color(0xFFFF6B6B)),
    GlassToastType.copied => (Icons.copy_rounded, glass.liveGreen),
  };

  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (ctx) => _GlassToastOverlay(
      message: message,
      icon: icon,
      accent: accent,
      glass: glass,
      duration: duration,
      onDone: () {
        if (entry.mounted) entry.remove();
      },
    ),
  );

  overlay.insert(entry);
}

class _GlassToastOverlay extends StatefulWidget {
  const _GlassToastOverlay({
    required this.message,
    required this.icon,
    required this.accent,
    required this.glass,
    required this.duration,
    required this.onDone,
  });

  final String message;
  final IconData icon;
  final Color accent;
  final AppThemeColors glass;
  final Duration duration;
  final VoidCallback onDone;

  @override
  State<_GlassToastOverlay> createState() => _GlassToastOverlayState();
}

class _GlassToastOverlayState extends State<_GlassToastOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _controller.forward();
    Future.delayed(widget.duration, () async {
      if (!mounted) return;
      await _controller.reverse();
      widget.onDone();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 20,
      right: 20,
      bottom: 98,
      child: IgnorePointer(
        child: Material(
          color: Colors.transparent,
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: widget.glass.isDark
                          ? const Color(0xCC241F44)
                          : const Color(0xEBFFFFFF),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: widget.accent.withValues(alpha: 0.45),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.glass.cardShadow,
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(widget.icon, size: 19, color: widget.accent),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.message,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: widget.glass.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
