import 'package:flutter/material.dart';

/// Plus Jakarta Sans type scale mapped onto the Material 3 `TextTheme`, plus
/// the mono and emoji styles that have no M3 slot. Styles carry no color; the
/// theme applies it.
abstract final class AppTypography {
  static const String sans = 'PlusJakartaSans';
  static const String mono = 'DMMono';
  static const String displayMono = 'JetBrainsMono';

  static TextStyle _sans(
    double size,
    double lineHeight,
    FontWeight weight, [
    double letterSpacing = 0,
  ]) {
    return TextStyle(
      fontFamily: sans,
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
    );
  }

  static final TextTheme textTheme = TextTheme(
    // Display/L
    displayLarge: _sans(34, 42, FontWeight.w800, -0.6),
    // Title/L
    headlineMedium: _sans(24, 32, FontWeight.w700, -0.3),
    // Title/M
    titleLarge: _sans(18, 24, FontWeight.w700, -0.1),
    // Title/S
    titleMedium: _sans(16, 22, FontWeight.w600),
    // Body/L
    bodyLarge: _sans(15, 22, FontWeight.w500),
    // Body/M
    bodyMedium: _sans(13, 19, FontWeight.w400),
    // Label/L
    labelLarge: _sans(14, 20, FontWeight.w600),
    // Label/M
    labelMedium: _sans(12, 16, FontWeight.w600, 0.1),
    // Label/Caps
    labelSmall: _sans(11, 14, FontWeight.w700, 0.8),
  );

  /// Entry name on the full-screen QR trading card.
  static final TextStyle cardTitle = _sans(20, 24, FontWeight.w700);

  /// Mono/M — link and detail previews.
  static const TextStyle monoM = TextStyle(
    fontFamily: mono,
    fontSize: 12,
    height: 18 / 12,
    fontWeight: FontWeight.w500,
  );

  /// Mono/L — full-screen text details.
  static const TextStyle monoL = TextStyle(
    fontFamily: mono,
    fontSize: 14,
    height: 23 / 14,
    fontWeight: FontWeight.w500,
  );

  /// Caption on the full-screen QR trading card.
  static const TextStyle displayCaption = TextStyle(
    fontFamily: displayMono,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.88,
  );

  /// Outlined name watermark on the full-screen QR trading card.
  static const TextStyle displayWatermark = TextStyle(
    fontFamily: displayMono,
    fontSize: 64,
    height: 1,
    fontWeight: FontWeight.w800,
    letterSpacing: 2.56,
  );

  static TextStyle emoji(double size) => TextStyle(fontSize: size, height: 1);
}
