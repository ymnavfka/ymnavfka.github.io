import 'package:flutter/material.dart';

/// Палитра сайта. Хранится как ThemeExtension, поэтому цвета доступны
/// из любого виджета через `context.palette`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.backgroundAlt,
    required this.surface,
    required this.surfaceHover,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentSoft,
    required this.accentContrast,
    required this.success,
    required this.glow,
  });

  final Color background;
  final Color backgroundAlt;
  final Color surface;
  final Color surfaceHover;
  final Color border;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentSoft;
  final Color accentContrast;
  final Color success;
  final Color glow;

  LinearGradient get accentGradient => LinearGradient(
    colors: [accent, accentSoft],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const dark = AppPalette(
    background: Color(0xFF0B0C10),
    backgroundAlt: Color(0xFF101218),
    surface: Color(0xFF15171F),
    surfaceHover: Color(0xFF1C1F29),
    border: Color(0x14FFFFFF),
    borderStrong: Color(0x29FFFFFF),
    textPrimary: Color(0xFFF2F3F5),
    textSecondary: Color(0xFFA9AEBB),
    textMuted: Color(0xFF6E7482),
    accent: Color(0xFFFFA23A),
    accentSoft: Color(0xFFFFCE7A),
    accentContrast: Color(0xFF1A1206),
    success: Color(0xFF4ADE80),
    glow: Color(0x33FFA23A),
  );

  static const light = AppPalette(
    background: Color(0xFFF7F6F3),
    backgroundAlt: Color(0xFFEFEDE8),
    surface: Color(0xFFFFFFFF),
    surfaceHover: Color(0xFFFBF8F3),
    border: Color(0x14000000),
    borderStrong: Color(0x24000000),
    textPrimary: Color(0xFF15171F),
    textSecondary: Color(0xFF54596A),
    textMuted: Color(0xFF868C9C),
    accent: Color(0xFFC26A0A),
    accentSoft: Color(0xFFE89B33),
    accentContrast: Color(0xFFFFFFFF),
    success: Color(0xFF15803D),
    glow: Color(0x1FC26A0A),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? backgroundAlt,
    Color? surface,
    Color? surfaceHover,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentSoft,
    Color? accentContrast,
    Color? success,
    Color? glow,
  }) {
    return AppPalette(
      background: background ?? this.background,
      backgroundAlt: backgroundAlt ?? this.backgroundAlt,
      surface: surface ?? this.surface,
      surfaceHover: surfaceHover ?? this.surfaceHover,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      accentContrast: accentContrast ?? this.accentContrast,
      success: success ?? this.success,
      glow: glow ?? this.glow,
    );
  }

  @override
  AppPalette lerp(covariant AppPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: mix(background, other.background),
      backgroundAlt: mix(backgroundAlt, other.backgroundAlt),
      surface: mix(surface, other.surface),
      surfaceHover: mix(surfaceHover, other.surfaceHover),
      border: mix(border, other.border),
      borderStrong: mix(borderStrong, other.borderStrong),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textMuted: mix(textMuted, other.textMuted),
      accent: mix(accent, other.accent),
      accentSoft: mix(accentSoft, other.accentSoft),
      accentContrast: mix(accentContrast, other.accentContrast),
      success: mix(success, other.success),
      glow: mix(glow, other.glow),
    );
  }
}

extension PaletteContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

abstract final class AppTheme {
  static ThemeData dark() => _build(AppPalette.dark, Brightness.dark);

  static ThemeData light() => _build(AppPalette.light, Brightness.light);

  static ThemeData _build(AppPalette palette, Brightness brightness) {
    final base = ThemeData(brightness: brightness, useMaterial3: true);

    return base.copyWith(
      extensions: [palette],
      scaffoldBackgroundColor: palette.background,
      canvasColor: palette.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: palette.accent,
        brightness: brightness,
      ).copyWith(surface: palette.surface, primary: palette.accent),
      textTheme: _textTheme(palette),
      dividerColor: palette.border,
      splashFactory: NoSplash.splashFactory,
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: palette.surfaceHover,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: palette.borderStrong),
        ),
        textStyle: TextStyle(
          color: palette.textPrimary,
          fontFamily: 'Inter',
          fontSize: 12,
        ),
        waitDuration: const Duration(milliseconds: 300),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(palette.borderStrong),
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(3),
      ),
    );
  }

  static TextTheme _textTheme(AppPalette palette) {
    TextStyle style(
      double size,
      FontWeight weight, {
      double height = 1.4,
      double spacing = 0,
      Color? color,
    }) => TextStyle(
      fontFamily: 'Inter',
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color ?? palette.textPrimary,
    );

    return TextTheme(
      displayLarge: style(64, FontWeight.w700, height: 1.05, spacing: -1.8),
      displayMedium: style(48, FontWeight.w700, height: 1.1, spacing: -1.2),
      headlineLarge: style(36, FontWeight.w700, height: 1.15, spacing: -0.8),
      headlineMedium: style(28, FontWeight.w600, height: 1.2, spacing: -0.4),
      headlineSmall: style(22, FontWeight.w600, height: 1.25),
      titleLarge: style(19, FontWeight.w600, height: 1.3),
      titleMedium: style(16, FontWeight.w600, height: 1.35),
      titleSmall: style(14, FontWeight.w600, height: 1.35),
      bodyLarge: style(
        17,
        FontWeight.w400,
        height: 1.65,
        color: palette.textSecondary,
      ),
      bodyMedium: style(
        15,
        FontWeight.w400,
        height: 1.6,
        color: palette.textSecondary,
      ),
      bodySmall: style(
        13,
        FontWeight.w400,
        height: 1.5,
        color: palette.textMuted,
      ),
      labelLarge: style(14, FontWeight.w600, height: 1.2),
      labelMedium: style(13, FontWeight.w500, height: 1.2),
      labelSmall: style(11, FontWeight.w600, height: 1.2, spacing: 0.8),
    );
  }
}
