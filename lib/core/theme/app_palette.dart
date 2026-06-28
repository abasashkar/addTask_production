import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Theme-aware semantic colors. Registered on [ThemeData] as an extension so
/// every widget can resolve the right color for the current (light/dark) theme
/// via `context.palette`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.scaffoldTop,
    required this.scaffoldBottom,
    required this.surface,
    required this.surfaceSoft,
    required this.sidebar,
    required this.primarySoft,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.iconButtonBg,
  });

  final Color scaffoldTop;
  final Color scaffoldBottom;
  final Color surface;
  final Color surfaceSoft;
  final Color sidebar;
  final Color primarySoft;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color iconButtonBg;

  static const light = AppPalette(
    scaffoldTop: Color(0xFFF7F7FC),
    scaffoldBottom: Color(0xFFEFF0F8),
    surface: Color(0xFFFFFFFF),
    surfaceSoft: Color(0xFFF5F6FA),
    sidebar: Color(0xFFFFFFFF),
    primarySoft: Color(0xFFEDEBFB),
    textPrimary: Color(0xFF1B1B2F),
    textSecondary: Color(0xFF8E8EA9),
    divider: Color(0xFFEDEEF3),
    iconButtonBg: Color(0xFFFFFFFF),
  );

  static const dark = AppPalette(
    scaffoldTop: Color(0xFF1A1827),
    scaffoldBottom: Color(0xFF131220),
    surface: Color(0xFF232132),
    surfaceSoft: Color(0xFF2B2940),
    sidebar: Color(0xFF1C1A28),
    primarySoft: Color(0xFF322C52),
    textPrimary: Color(0xFFF4F4FA),
    textSecondary: Color(0xFF9A98B3),
    divider: Color(0xFF2E2C3E),
    iconButtonBg: Color(0xFF232132),
  );

  @override
  AppPalette copyWith({
    Color? scaffoldTop,
    Color? scaffoldBottom,
    Color? surface,
    Color? surfaceSoft,
    Color? sidebar,
    Color? primarySoft,
    Color? textPrimary,
    Color? textSecondary,
    Color? divider,
    Color? iconButtonBg,
  }) {
    return AppPalette(
      scaffoldTop: scaffoldTop ?? this.scaffoldTop,
      scaffoldBottom: scaffoldBottom ?? this.scaffoldBottom,
      surface: surface ?? this.surface,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      sidebar: sidebar ?? this.sidebar,
      primarySoft: primarySoft ?? this.primarySoft,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      divider: divider ?? this.divider,
      iconButtonBg: iconButtonBg ?? this.iconButtonBg,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      scaffoldTop: Color.lerp(scaffoldTop, other.scaffoldTop, t)!,
      scaffoldBottom: Color.lerp(scaffoldBottom, other.scaffoldBottom, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceSoft: Color.lerp(surfaceSoft, other.surfaceSoft, t)!,
      sidebar: Color.lerp(sidebar, other.sidebar, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      iconButtonBg: Color.lerp(iconButtonBg, other.iconButtonBg, t)!,
    );
  }
}

/// Brand colors that stay the same across light/dark, plus the active palette.
extension PaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;

  /// Convenience for the always-on brand purple.
  Color get primary => AppColors.primary;
}
