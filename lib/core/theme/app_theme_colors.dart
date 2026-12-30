import 'dart:ui';

import 'package:flutter/material.dart';

/// Semantic design tokens for the Liquid Glass theme system.
///
/// Access anywhere via `Theme.of(context).extension<AppThemeColors>()!`
/// or the convenient `context.glass` getter.
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.isDark,
    required this.bgTopLeft,
    required this.bgTopRight,
    required this.bgMiddle,
    required this.bgBottom,
    required this.glowTopRight,
    required this.glowBottomLeft,
    required this.glassFill,
    required this.glassFillStrong,
    required this.glassInnerFill,
    required this.inputFill,
    required this.borderSpecular,
    required this.borderSubtle,
    required this.borderFocus,
    required this.primaryGradientStart,
    required this.primaryGradientEnd,
    required this.primaryShadow,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textAccent,
    required this.onPrimary,
    required this.iconPrimary,
    required this.iconMuted,
    required this.accent,
    required this.liveGreen,
    required this.liveGreenBg,
    required this.badgeBg,
    required this.badgeText,
    required this.navBg,
    required this.navActivePill,
    required this.navActiveIcon,
    required this.navInactiveIcon,
    required this.cardShadow,
    required this.logoBgStart,
    required this.logoBgEnd,
    required this.progressTrack,
    required this.progressFill,
    required this.dotActive,
    required this.dotInactive,
    required this.dividerColor,
    this.blurSigma = 18.0,
  });

  final bool isDark;

  // Ambient scaffold background
  final Color bgTopLeft;
  final Color bgTopRight;
  final Color bgMiddle;
  final Color bgBottom;
  final Color glowTopRight;
  final Color glowBottomLeft;

  // Glass surfaces
  final Color glassFill;
  final Color glassFillStrong;
  final Color glassInnerFill;
  final Color inputFill;

  // Specular borders
  final Color borderSpecular;
  final Color borderSubtle;
  final Color borderFocus;

  // Primary action gradient
  final Color primaryGradientStart;
  final Color primaryGradientEnd;
  final Color primaryShadow;

  // Typography
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textAccent;
  final Color onPrimary;

  // Icons & accents
  final Color iconPrimary;
  final Color iconMuted;
  final Color accent;
  final Color liveGreen;
  final Color liveGreenBg;
  final Color badgeBg;
  final Color badgeText;

  // Bottom nav
  final Color navBg;
  final Color navActivePill;
  final Color navActiveIcon;
  final Color navInactiveIcon;

  // Elevation & brand
  final Color cardShadow;
  final Color logoBgStart;
  final Color logoBgEnd;
  final Color progressTrack;
  final Color progressFill;
  final Color dotActive;
  final Color dotInactive;
  final Color dividerColor;

  final double blurSigma;

  /// Default Dark — Deep Violet / Cosmic Indigo Glass.
  static const dark = AppThemeColors(
    isDark: true,
    bgTopLeft: Color(0xFF1F1D47),
    bgTopRight: Color(0xFF3E3170),
    bgMiddle: Color(0xFF211C42),
    bgBottom: Color(0xFF121229),
    glowTopRight: Color(0x665B43B8),
    glowBottomLeft: Color(0x3D4338CA),
    glassFill: Color(0x285B5288),
    glassFillStrong: Color(0x38665C99),
    glassInnerFill: Color(0x2E7469AB),
    inputFill: Color(0x331B1838),
    borderSpecular: Color(0x24FFFFFF),
    borderSubtle: Color(0x16FFFFFF),
    borderFocus: Color(0x80A78BFA),
    primaryGradientStart: Color(0xFF6347C7),
    primaryGradientEnd: Color(0xFF43309D),
    primaryShadow: Color(0x555239B5),
    textPrimary: Color(0xFFF6F5FF),
    textSecondary: Color(0xFFC2BFE0),
    textMuted: Color(0xFF938FB5),
    textAccent: Color(0xFFD5CEFF),
    onPrimary: Color(0xFFFFFFFF),
    iconPrimary: Color(0xFFF6F5FF),
    iconMuted: Color(0xFFB1ADD1),
    accent: Color(0xFF8B72F8),
    liveGreen: Color(0xFF5EEAD4),
    liveGreenBg: Color(0x265EEAD4),
    badgeBg: Color(0xFF6347C7),
    badgeText: Color(0xFFFFFFFF),
    navBg: Color(0x99352E5B),
    navActivePill: Color(0x558A7BBF),
    navActiveIcon: Color(0xFFFFFFFF),
    navInactiveIcon: Color(0xFFB8B4D4),
    cardShadow: Color(0x4509071A),
    logoBgStart: Color(0xFF6E56CF),
    logoBgEnd: Color(0xFF4E39A8),
    progressTrack: Color(0x33FFFFFF),
    progressFill: Color(0xFFDCD5FF),
    dotActive: Color(0xFFDCD5FF),
    dotInactive: Color(0x4DFFFFFF),
    dividerColor: Color(0x24FFFFFF),
  );

  /// Light — Soft Lavender Glass.
  static const light = AppThemeColors(
    isDark: false,
    bgTopLeft: Color(0xFFF6F3FF),
    bgTopRight: Color(0xFFE1D4FF),
    bgMiddle: Color(0xFFEEE8FF),
    bgBottom: Color(0xFFE8E0FC),
    glowTopRight: Color(0x66C4B5FD),
    glowBottomLeft: Color(0x4DD8B4FE),
    glassFill: Color(0xB8FFFFFF),
    glassFillStrong: Color(0xDCFFFFFF),
    glassInnerFill: Color(0xD9F5F2FF),
    inputFill: Color(0xCCFFFFFF),
    borderSpecular: Color(0xE6FFFFFF),
    borderSubtle: Color(0x224C3B94),
    borderFocus: Color(0xFF6D4AFF),
    primaryGradientStart: Color(0xFF5234A5),
    primaryGradientEnd: Color(0xFF36227A),
    primaryShadow: Color(0x40442B91),
    textPrimary: Color(0xFF1F163E),
    textSecondary: Color(0xFF4E446E),
    textMuted: Color(0xFF756B94),
    textAccent: Color(0xFF4A2F9B),
    onPrimary: Color(0xFFFFFFFF),
    iconPrimary: Color(0xFF231942),
    iconMuted: Color(0xFF6E648F),
    accent: Color(0xFF5B3FC4),
    liveGreen: Color(0xFF0E7C5B),
    liveGreenBg: Color(0x1F0E7C5B),
    badgeBg: Color(0xFF4A2F9B),
    badgeText: Color(0xFFFFFFFF),
    navBg: Color(0xE0FFFFFF),
    navActivePill: Color(0xFFE5DCFF),
    navActiveIcon: Color(0xFF3D2487),
    navInactiveIcon: Color(0xFF5E537D),
    cardShadow: Color(0x1A2E1A6B),
    logoBgStart: Color(0xFF6A4FD1),
    logoBgEnd: Color(0xFF4A31A3),
    progressTrack: Color(0x224A2F9B),
    progressFill: Color(0xFF4A2F9B),
    dotActive: Color(0xFF4A2F9B),
    dotInactive: Color(0x334A2F9B),
    dividerColor: Color(0x1F3D2487),
  );

  /// Blue Glass — Deep Ocean Navy / Royal Blue Glass.
  static const blue = AppThemeColors(
    isDark: true,
    bgTopLeft: Color(0xFF13294B),
    bgTopRight: Color(0xFF1F4B85),
    bgMiddle: Color(0xFF102443),
    bgBottom: Color(0xFF091529),
    glowTopRight: Color(0x662563EB),
    glowBottomLeft: Color(0x3D1D4ED8),
    glassFill: Color(0x2B2F5A8E),
    glassFillStrong: Color(0x3B38679F),
    glassInnerFill: Color(0x334173AE),
    inputFill: Color(0x330F2340),
    borderSpecular: Color(0x29CFE6FF),
    borderSubtle: Color(0x1ACFE6FF),
    borderFocus: Color(0x8860A5FA),
    primaryGradientStart: Color(0xFF2F64B5),
    primaryGradientEnd: Color(0xFF1D4485),
    primaryShadow: Color(0x551E4A91),
    textPrimary: Color(0xFFF3F8FF),
    textSecondary: Color(0xFFB8D0EE),
    textMuted: Color(0xFF88A6CC),
    textAccent: Color(0xFFCFE6FF),
    onPrimary: Color(0xFFFFFFFF),
    iconPrimary: Color(0xFFF3F8FF),
    iconMuted: Color(0xFFA9C5E6),
    accent: Color(0xFF3B82F6),
    liveGreen: Color(0xFF6EE7B7),
    liveGreenBg: Color(0x246EE7B7),
    badgeBg: Color(0xFF2563EB),
    badgeText: Color(0xFFFFFFFF),
    navBg: Color(0x9923446E),
    navActivePill: Color(0x664978AD),
    navActiveIcon: Color(0xFFFFFFFF),
    navInactiveIcon: Color(0xFFB0CAE8),
    cardShadow: Color(0x4D050D1C),
    logoBgStart: Color(0xFF3B74C4),
    logoBgEnd: Color(0xFF225094),
    progressTrack: Color(0x33CFE6FF),
    progressFill: Color(0xFFCFE6FF),
    dotActive: Color(0xFFCFE6FF),
    dotInactive: Color(0x4DCFE6FF),
    dividerColor: Color(0x26CFE6FF),
  );

  @override
  AppThemeColors copyWith({
    bool? isDark,
    Color? bgTopLeft,
    Color? bgTopRight,
    Color? bgMiddle,
    Color? bgBottom,
    Color? glowTopRight,
    Color? glowBottomLeft,
    Color? glassFill,
    Color? glassFillStrong,
    Color? glassInnerFill,
    Color? inputFill,
    Color? borderSpecular,
    Color? borderSubtle,
    Color? borderFocus,
    Color? primaryGradientStart,
    Color? primaryGradientEnd,
    Color? primaryShadow,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textAccent,
    Color? onPrimary,
    Color? iconPrimary,
    Color? iconMuted,
    Color? accent,
    Color? liveGreen,
    Color? liveGreenBg,
    Color? badgeBg,
    Color? badgeText,
    Color? navBg,
    Color? navActivePill,
    Color? navActiveIcon,
    Color? navInactiveIcon,
    Color? cardShadow,
    Color? logoBgStart,
    Color? logoBgEnd,
    Color? progressTrack,
    Color? progressFill,
    Color? dotActive,
    Color? dotInactive,
    Color? dividerColor,
    double? blurSigma,
  }) {
    return AppThemeColors(
      isDark: isDark ?? this.isDark,
      bgTopLeft: bgTopLeft ?? this.bgTopLeft,
      bgTopRight: bgTopRight ?? this.bgTopRight,
      bgMiddle: bgMiddle ?? this.bgMiddle,
      bgBottom: bgBottom ?? this.bgBottom,
      glowTopRight: glowTopRight ?? this.glowTopRight,
      glowBottomLeft: glowBottomLeft ?? this.glowBottomLeft,
      glassFill: glassFill ?? this.glassFill,
      glassFillStrong: glassFillStrong ?? this.glassFillStrong,
      glassInnerFill: glassInnerFill ?? this.glassInnerFill,
      inputFill: inputFill ?? this.inputFill,
      borderSpecular: borderSpecular ?? this.borderSpecular,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderFocus: borderFocus ?? this.borderFocus,
      primaryGradientStart: primaryGradientStart ?? this.primaryGradientStart,
      primaryGradientEnd: primaryGradientEnd ?? this.primaryGradientEnd,
      primaryShadow: primaryShadow ?? this.primaryShadow,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textAccent: textAccent ?? this.textAccent,
      onPrimary: onPrimary ?? this.onPrimary,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconMuted: iconMuted ?? this.iconMuted,
      accent: accent ?? this.accent,
      liveGreen: liveGreen ?? this.liveGreen,
      liveGreenBg: liveGreenBg ?? this.liveGreenBg,
      badgeBg: badgeBg ?? this.badgeBg,
      badgeText: badgeText ?? this.badgeText,
      navBg: navBg ?? this.navBg,
      navActivePill: navActivePill ?? this.navActivePill,
      navActiveIcon: navActiveIcon ?? this.navActiveIcon,
      navInactiveIcon: navInactiveIcon ?? this.navInactiveIcon,
      cardShadow: cardShadow ?? this.cardShadow,
      logoBgStart: logoBgStart ?? this.logoBgStart,
      logoBgEnd: logoBgEnd ?? this.logoBgEnd,
      progressTrack: progressTrack ?? this.progressTrack,
      progressFill: progressFill ?? this.progressFill,
      dotActive: dotActive ?? this.dotActive,
      dotInactive: dotInactive ?? this.dotInactive,
      dividerColor: dividerColor ?? this.dividerColor,
      blurSigma: blurSigma ?? this.blurSigma,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      isDark: t < 0.5 ? isDark : other.isDark,
      bgTopLeft: Color.lerp(bgTopLeft, other.bgTopLeft, t)!,
      bgTopRight: Color.lerp(bgTopRight, other.bgTopRight, t)!,
      bgMiddle: Color.lerp(bgMiddle, other.bgMiddle, t)!,
      bgBottom: Color.lerp(bgBottom, other.bgBottom, t)!,
      glowTopRight: Color.lerp(glowTopRight, other.glowTopRight, t)!,
      glowBottomLeft: Color.lerp(glowBottomLeft, other.glowBottomLeft, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassFillStrong: Color.lerp(glassFillStrong, other.glassFillStrong, t)!,
      glassInnerFill: Color.lerp(glassInnerFill, other.glassInnerFill, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      borderSpecular: Color.lerp(borderSpecular, other.borderSpecular, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderFocus: Color.lerp(borderFocus, other.borderFocus, t)!,
      primaryGradientStart:
          Color.lerp(primaryGradientStart, other.primaryGradientStart, t)!,
      primaryGradientEnd:
          Color.lerp(primaryGradientEnd, other.primaryGradientEnd, t)!,
      primaryShadow: Color.lerp(primaryShadow, other.primaryShadow, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textAccent: Color.lerp(textAccent, other.textAccent, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconMuted: Color.lerp(iconMuted, other.iconMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      liveGreen: Color.lerp(liveGreen, other.liveGreen, t)!,
      liveGreenBg: Color.lerp(liveGreenBg, other.liveGreenBg, t)!,
      badgeBg: Color.lerp(badgeBg, other.badgeBg, t)!,
      badgeText: Color.lerp(badgeText, other.badgeText, t)!,
      navBg: Color.lerp(navBg, other.navBg, t)!,
      navActivePill: Color.lerp(navActivePill, other.navActivePill, t)!,
      navActiveIcon: Color.lerp(navActiveIcon, other.navActiveIcon, t)!,
      navInactiveIcon: Color.lerp(navInactiveIcon, other.navInactiveIcon, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      logoBgStart: Color.lerp(logoBgStart, other.logoBgStart, t)!,
      logoBgEnd: Color.lerp(logoBgEnd, other.logoBgEnd, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      progressFill: Color.lerp(progressFill, other.progressFill, t)!,
      dotActive: Color.lerp(dotActive, other.dotActive, t)!,
      dotInactive: Color.lerp(dotInactive, other.dotInactive, t)!,
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t)!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t)!,
    );
  }
}

extension AppThemeColorsX on BuildContext {
  /// Quick access to the active Liquid Glass color palette.
  AppThemeColors get glass =>
      Theme.of(this).extension<AppThemeColors>() ?? AppThemeColors.dark;
}
