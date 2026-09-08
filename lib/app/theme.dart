import 'package:flutter/material.dart';

/// Brand palette for SI — deep indigo/purple with gold accents.
abstract final class SiPalette {
  static const voidBlack = Color(0xFF07041A);
  static const deepIndigo = Color(0xFF120A2E);
  static const royalPurple = Color(0xFF24124A);
  static const nebula = Color(0xFF3D1E73);
  static const twilight = Color(0xFF6B4CFF);
  static const gold = Color(0xFFE4C56A);
  static const goldDeep = Color(0xFFB8892A);
  static const champagne = Color(0xFFF4E7C3);
  static const moon = Color(0xFFF6F1E8);
  static const mist = Color(0xFFC9C0E0);

  static const lightCanvas = Color(0xFFF4EEFF);
  static const lightSurface = Color(0xFFFFFBFF);
  static const lightInk = Color(0xFF1A1033);
}

@immutable
class SiGlow extends ThemeExtension<SiGlow> {
  const SiGlow({
    required this.gold,
    required this.violet,
    required this.cardFill,
    required this.cardBorder,
    required this.star,
  });

  final Color gold;
  final Color violet;
  final Color cardFill;
  final Color cardBorder;
  final Color star;

  static const dark = SiGlow(
    gold: Color(0x66E4C56A),
    violet: Color(0x886B4CFF),
    cardFill: Color(0xCC160C32),
    cardBorder: Color(0x55E4C56A),
    star: Color(0xE6F4E7C3),
  );

  static const light = SiGlow(
    gold: Color(0x55B8892A),
    violet: Color(0x446B4CFF),
    cardFill: Color(0xF2FFFFFF),
    cardBorder: Color(0x66B8892A),
    star: Color(0x996B4CFF),
  );

  @override
  SiGlow copyWith({
    Color? gold,
    Color? violet,
    Color? cardFill,
    Color? cardBorder,
    Color? star,
  }) {
    return SiGlow(
      gold: gold ?? this.gold,
      violet: violet ?? this.violet,
      cardFill: cardFill ?? this.cardFill,
      cardBorder: cardBorder ?? this.cardBorder,
      star: star ?? this.star,
    );
  }

  @override
  SiGlow lerp(ThemeExtension<SiGlow>? other, double t) {
    if (other is! SiGlow) return this;
    return SiGlow(
      gold: Color.lerp(gold, other.gold, t)!,
      violet: Color.lerp(violet, other.violet, t)!,
      cardFill: Color.lerp(cardFill, other.cardFill, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      star: Color.lerp(star, other.star, t)!,
    );
  }
}

abstract final class SiTheme {
  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        scheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: SiPalette.gold,
          onPrimary: SiPalette.voidBlack,
          secondary: SiPalette.twilight,
          onSecondary: SiPalette.moon,
          tertiary: SiPalette.goldDeep,
          onTertiary: SiPalette.moon,
          error: Color(0xFFFFB4AB),
          onError: Color(0xFF690005),
          surface: SiPalette.deepIndigo,
          onSurface: SiPalette.moon,
          onSurfaceVariant: SiPalette.mist,
          outline: Color(0x55E4C56A),
          outlineVariant: Color(0x33C9C0E0),
          inverseSurface: SiPalette.moon,
          onInverseSurface: SiPalette.voidBlack,
          inversePrimary: SiPalette.goldDeep,
          surfaceContainerHighest: SiPalette.royalPurple,
        ),
        scaffold: SiPalette.voidBlack,
        glow: SiGlow.dark,
      );

  static ThemeData light() => _build(
        brightness: Brightness.light,
        scheme: const ColorScheme(
          brightness: Brightness.light,
          primary: SiPalette.goldDeep,
          onPrimary: Colors.white,
          secondary: Color(0xFF5B3FA6),
          onSecondary: Colors.white,
          tertiary: SiPalette.twilight,
          onTertiary: Colors.white,
          error: Color(0xFFBA1A1A),
          onError: Colors.white,
          surface: SiPalette.lightSurface,
          onSurface: SiPalette.lightInk,
          onSurfaceVariant: Color(0xFF524A67),
          outline: Color(0x88B8892A),
          outlineVariant: Color(0x33B8892A),
          inverseSurface: SiPalette.deepIndigo,
          onInverseSurface: SiPalette.moon,
          inversePrimary: SiPalette.gold,
          surfaceContainerHighest: Color(0xFFE9DFFF),
        ),
        scaffold: SiPalette.lightCanvas,
        glow: SiGlow.light,
      );

  static ThemeData _build({
    required Brightness brightness,
    required ColorScheme scheme,
    required Color scaffold,
    required SiGlow glow,
  }) {
    final isDark = brightness == Brightness.dark;
    final display = TextStyle(
      fontFamily: 'Cinzel',
      color: scheme.onSurface,
      letterSpacing: 1.4,
      height: 1.2,
    );
    final body = TextStyle(
      fontFamily: 'Outfit',
      color: scheme.onSurface,
      height: 1.45,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      canvasColor: scaffold,
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      textTheme: TextTheme(
        displayLarge: display.copyWith(fontSize: 44, fontWeight: FontWeight.w600),
        displayMedium: display.copyWith(fontSize: 34, fontWeight: FontWeight.w600),
        headlineLarge: display.copyWith(fontSize: 28, fontWeight: FontWeight.w600),
        headlineMedium: display.copyWith(fontSize: 22, fontWeight: FontWeight.w600),
        headlineSmall: display.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          letterSpacing: 2.2,
        ),
        titleLarge: body.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
        titleMedium: body.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        titleSmall: body.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
        bodyLarge: body.copyWith(fontSize: 16),
        bodyMedium: body.copyWith(fontSize: 14, color: scheme.onSurfaceVariant),
        bodySmall: body.copyWith(fontSize: 12, color: scheme.onSurfaceVariant),
        labelLarge: body.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
        labelMedium: body.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.1,
        ),
        labelSmall: body.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.6,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        foregroundColor: scheme.onSurface,
        titleTextStyle: display.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 3,
          color: scheme.onSurface,
        ),
      ),
      iconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      dividerColor: scheme.outlineVariant,
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        backgroundColor: isDark
            ? const Color(0xE60B061F)
            : const Color(0xF2FFF8FF),
        indicatorColor: isDark
            ? const Color(0x33E4C56A)
            : const Color(0x33B8892A),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Outfit',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            letterSpacing: 0.4,
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          );
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? SiPalette.royalPurple : SiPalette.lightInk,
        contentTextStyle: body.copyWith(
          color: SiPalette.moon,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      extensions: <ThemeExtension<dynamic>>[glow],
    );
  }
}

extension SiThemeX on BuildContext {
  SiGlow get glow => Theme.of(this).extension<SiGlow>() ?? SiGlow.dark;
}
