import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Semantic color palette supporting both Dark (cyber/terminal) and Light
/// (high-contrast opposite) themes with smooth lerp transitions.
@immutable
class AppColorPalette extends ThemeExtension<AppColorPalette> {
  // Backgrounds & Surfaces
  final Color background;
  final Color surface;
  final Color card;
  final Color cardHover;

  // Accents
  final Color cyan;
  final Color sky;
  final Color emerald;
  final Color indigo;
  final Color amber;
  final Color rose;
  final Color onPrimary;

  // Borders & Dividers
  final Color border;
  final Color borderLight;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  // Shadow base
  final Color shadow;

  const AppColorPalette({
    required this.background,
    required this.surface,
    required this.card,
    required this.cardHover,
    required this.cyan,
    required this.sky,
    required this.emerald,
    required this.indigo,
    required this.amber,
    required this.rose,
    required this.onPrimary,
    required this.border,
    required this.borderLight,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.shadow,
  });

  static const AppColorPalette dark = AppColorPalette(
    background: Color(0xFF0A0D14),
    surface: Color(0xFF121824),
    card: Color(0xFF161E2E),
    cardHover: Color(0xFF1C273B),
    cyan: Color(0xFF00E5FF),
    sky: Color(0xFF38BDF8),
    emerald: Color(0xFF10B981),
    indigo: Color(0xFF818CF8),
    amber: Color(0xFFF59E0B),
    rose: Color(0xFFF43F5E),
    onPrimary: Colors.black,
    border: Color(0xFF222F44),
    borderLight: Color(0xFF2E3E5B),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    shadow: Colors.black,
  );

  static const AppColorPalette light = AppColorPalette(
    background: Color(0xFFF5F7FB),
    surface: Color(0xFFEAF0F7),
    card: Color(0xFFFFFFFF),
    cardHover: Color(0xFFF8FAFC),
    cyan: Color(0xFF0891B2),
    sky: Color(0xFF0284C7),
    emerald: Color(0xFF059669),
    indigo: Color(0xFF4F46E5),
    amber: Color(0xFFD97706),
    rose: Color(0xFFE11D48),
    onPrimary: Colors.white,
    border: Color(0xFFDCE4F0),
    borderLight: Color(0xFFCBD5E1),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF64748B),
    shadow: Color(0xFF0F172A),
  );

  @override
  AppColorPalette copyWith({
    Color? background,
    Color? surface,
    Color? card,
    Color? cardHover,
    Color? cyan,
    Color? sky,
    Color? emerald,
    Color? indigo,
    Color? amber,
    Color? rose,
    Color? onPrimary,
    Color? border,
    Color? borderLight,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? shadow,
  }) {
    return AppColorPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      cardHover: cardHover ?? this.cardHover,
      cyan: cyan ?? this.cyan,
      sky: sky ?? this.sky,
      emerald: emerald ?? this.emerald,
      indigo: indigo ?? this.indigo,
      amber: amber ?? this.amber,
      rose: rose ?? this.rose,
      onPrimary: onPrimary ?? this.onPrimary,
      border: border ?? this.border,
      borderLight: borderLight ?? this.borderLight,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppColorPalette lerp(ThemeExtension<AppColorPalette>? other, double t) {
    if (other is! AppColorPalette) return this;
    return AppColorPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardHover: Color.lerp(cardHover, other.cardHover, t)!,
      cyan: Color.lerp(cyan, other.cyan, t)!,
      sky: Color.lerp(sky, other.sky, t)!,
      emerald: Color.lerp(emerald, other.emerald, t)!,
      indigo: Color.lerp(indigo, other.indigo, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      rose: Color.lerp(rose, other.rose, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderLight: Color.lerp(borderLight, other.borderLight, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppColorPalette get colors =>
      Theme.of(this).extension<AppColorPalette>() ?? AppColorPalette.dark;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

class AppColors {
  static AppColorPalette of(BuildContext context) => context.colors;

  // Legacy static dark defaults kept for backwards compatibility
  static const Color background = Color(0xFF0A0D14);
  static const Color surface = Color(0xFF121824);
  static const Color card = Color(0xFF161E2E);
  static const Color cardHover = Color(0xFF1C273B);

  static const Color cyan = Color(0xFF00E5FF);
  static const Color sky = Color(0xFF38BDF8);
  static const Color emerald = Color(0xFF10B981);
  static const Color indigo = Color(0xFF818CF8);
  static const Color amber = Color(0xFFF59E0B);
  static const Color rose = Color(0xFFF43F5E);

  static const Color border = Color(0xFF222F44);
  static const Color borderLight = Color(0xFF2E3E5B);

  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
}

class AppTheme {
  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        palette: AppColorPalette.dark,
      );

  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        palette: AppColorPalette.light,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppColorPalette palette,
  }) {
    final isDark = brightness == Brightness.dark;
    final baseTextTheme = isDark
        ? Typography.material2021().white
        : Typography.material2021().black;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: palette.background,
      extensions: [palette],
      colorScheme: isDark
          ? ColorScheme.dark(
              primary: palette.cyan,
              secondary: palette.sky,
              surface: palette.surface,
              error: palette.rose,
              onPrimary: palette.onPrimary,
              onSecondary: palette.onPrimary,
              onSurface: palette.textPrimary,
            )
          : ColorScheme.light(
              primary: palette.cyan,
              secondary: palette.sky,
              surface: palette.surface,
              error: palette.rose,
              onPrimary: palette.onPrimary,
              onSecondary: palette.onPrimary,
              onSurface: palette.textPrimary,
            ),
      textTheme: GoogleFonts.interTextTheme(baseTextTheme).copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: palette.textPrimary,
          letterSpacing: -1.0,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: palette.textPrimary,
          letterSpacing: -0.5,
        ),
        displaySmall: GoogleFonts.spaceGrotesk(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: palette.textSecondary,
          height: 1.6,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: palette.textSecondary,
          height: 1.5,
        ),
        labelLarge: GoogleFonts.spaceGrotesk(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: palette.border,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.surface,
        contentTextStyle: GoogleFonts.inter(color: palette.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: palette.cyan),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
