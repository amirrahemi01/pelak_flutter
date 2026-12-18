import 'package:flutter/material.dart';

const plateBlue = Color(0xFF0B47C9);
const fontFamily = 'Vazirmatn';

/// Colors for the physical-plate illustration. The plate keeps its light
/// body in dark mode, like the real thing.
class PlateColors {
  const PlateColors._();

  static const body = Color(0xFFF8F7F2);
  static const ink = Color(0xFF151A24);
  static const strip = plateBlue;
  static const flagGreen = Color(0xFF1FA34A);
  static const flagRed = Color(0xFFD7263D);
}

/// The app's palette. One accent on warm neutrals; surfaces are tonal and
/// borderless, with hairlines only where a divider is needed.
@immutable
class Tones extends ThemeExtension<Tones> {
  const Tones({
    required this.bg,
    required this.surface,
    required this.tonal,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.accentSoft,
    required this.line,
  });

  final Color bg;
  final Color surface;
  final Color tonal;
  final Color ink;
  final Color muted;
  final Color accent;
  final Color accentSoft;
  final Color line;

  static const light = Tones(
    bg: Color(0xFFF3F3EF),
    surface: Color(0xFFFFFFFF),
    tonal: Color(0xFFEAEAE4),
    ink: Color(0xFF0D1016),
    muted: Color(0xFF6D7180),
    accent: Color(0xFF2D5BFF),
    accentSoft: Color(0xFFE2E8FF),
    line: Color(0xFFE3E3DC),
  );

  static const dark = Tones(
    bg: Color(0xFF0B0C10),
    surface: Color(0xFF14171F),
    tonal: Color(0xFF1E222C),
    ink: Color(0xFFF2F3F7),
    muted: Color(0xFF9097AB),
    accent: Color(0xFF7C97FF),
    accentSoft: Color(0xFF1B2347),
    line: Color(0xFF262B37),
  );

  @override
  Tones copyWith() => this;

  @override
  Tones lerp(Tones? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return Tones(
      bg: l(bg, other.bg),
      surface: l(surface, other.surface),
      tonal: l(tonal, other.tonal),
      ink: l(ink, other.ink),
      muted: l(muted, other.muted),
      accent: l(accent, other.accent),
      accentSoft: l(accentSoft, other.accentSoft),
      line: l(line, other.line),
    );
  }
}

extension TonesX on BuildContext {
  Tones get tones => Theme.of(this).extension<Tones>()!;
}

ThemeData buildTheme(Brightness brightness) {
  final t = brightness == Brightness.dark ? Tones.dark : Tones.light;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: t.accent,
        brightness: brightness,
      ).copyWith(
        surface: t.surface,
        onSurface: t.ink,
        onSurfaceVariant: t.muted,
        primary: t.accent,
        primaryContainer: t.accentSoft,
        onPrimaryContainer: t.accent,
        outlineVariant: t.line,
        surfaceContainerHighest: t.tonal,
      );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: t.bg,
    extensions: [t],
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    dividerTheme: DividerThemeData(color: t.line, thickness: 1, space: 1),
    textSelectionTheme: TextSelectionThemeData(cursorColor: t.accent),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: t.ink,
      contentTextStyle: TextStyle(fontFamily: fontFamily, color: t.bg),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
