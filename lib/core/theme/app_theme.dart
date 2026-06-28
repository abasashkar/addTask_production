import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_palette.dart';

/// Application themes (light + dark). Custom semantic colors live in
/// [AppPalette], registered here as a theme extension.
class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light, AppPalette.light);
  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final base = ThemeData(brightness: brightness, useMaterial3: true);
    final textTheme = GoogleFonts.poppinsTextTheme(base.textTheme).apply(
      bodyColor: palette.textPrimary,
      displayColor: palette.textPrimary,
    );

    return base.copyWith(
      scaffoldBackgroundColor: palette.scaffoldBottom,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        surface: palette.surface,
        brightness: brightness,
      ),
      textTheme: textTheme,
      dividerColor: palette.divider,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      extensions: [palette],
    );
  }
}
