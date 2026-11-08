import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/entry_palette.dart';
import 'package:qrwallet/models/entry_color.dart';

/// Semantic colors with no Material 3 role. Everything that does map to an M3
/// role (surface, onSurface, primary, error...) lives on the `ColorScheme`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.ink,
    required this.onInk,
    required this.line,
    required this.ink2,
    required this.ink3,
    required this.accentSoft,
    required this.success,
    required this.successSoft,
    required this.danger,
    required this.dangerSoft,
    required this.scrim,
    required this.entries,
  });

  final Color bg;
  final Color surface;
  final Color surface2;
  final Color ink;
  final Color onInk;
  final Color line;
  final Color ink2;
  final Color ink3;
  final Color accentSoft;
  final Color success;
  final Color successSoft;
  final Color danger;
  final Color dangerSoft;
  final Color scrim;
  final Map<EntryColor, EntryTint> entries;

  // Display surfaces keep the same values in light and dark mode.
  static const Color displayBg = Color(0xFF12141A);
  static const Color displayInk = Color(0xFFF3F4F6);
  static const Color displayInk2 = Color(0xFFA4A8B3);
  static const Color displayLine = Color(0xFF2A2D36);
  static const Color qrCard = Color(0xFFFFFFFF);
  static const Color qrInk = Color(0xFF000000);
  static const Color scanGradientTop = Color(0xFF212630);
  static const Color scanGradientBottom = Color(0xFF0D0D12);
  static const Color scanLineGlow = Color(0xFFFFB021);

  static const Color cardBorder = Color(0x73FFFFFF);
  static const Color cardCaption = Color(0xBFFFFFFF);
  static const Color cardHint = Color(0xE6FFFFFF);
  static const Color cardSheenLight = Color(0x57FFFFFF);
  static const Color cardSheenClear = Color(0x00FFFFFF);
  static const Color cardSheenDark = Color(0x2E000000);

  static const double watermarkFirstOpacity = 0.18;
  static const double watermarkLastOpacity = 0.34;
  static const Alignment cardSheenBegin = Alignment(-0.9, -0.44);
  static const Alignment cardSheenEnd = Alignment(0.9, 0.44);
  static const List<double> cardSheenStops = [0, 0.32143, 0.71429];

  static const double sheetScrimOpacity = 0.55;
  static const double displayScrimOpacity = 0.62;
  static const double disabledBackgroundOpacity = 0.12;
  static const double disabledContentOpacity = 0.38;

  static const AppColors light = AppColors(
    bg: Color(0xFFF4F5F7),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFECEEF2),
    ink: Color(0xFF12141A),
    onInk: Color(0xFFFFFFFF),
    line: Color(0xFFE3E6EA),
    ink2: Color(0xFF5B606B),
    ink3: Color(0xFF8D919B),
    accentSoft: Color(0xFFE4E7EC),
    success: Color(0xFF17895A),
    successSoft: Color(0xFFDDF3E9),
    danger: Color(0xFFD13B3B),
    dangerSoft: Color(0xFFFBE3E1),
    scrim: Color(0xFF12141A),
    entries: EntryPalette.light,
  );

  static const AppColors dark = AppColors(
    bg: Color(0xFF0E0F13),
    surface: Color(0xFF181A20),
    surface2: Color(0xFF23262E),
    ink: Color(0xFFF3F4F6),
    onInk: Color(0xFF12141A),
    line: Color(0xFF2A2D36),
    ink2: Color(0xFFA4A8B3),
    ink3: Color(0xFF747884),
    accentSoft: Color(0xFF2A2D36),
    success: Color(0xFF3DD69A),
    successSoft: Color(0xFF12342A),
    danger: Color(0xFFFF6B6B),
    dangerSoft: Color(0xFF3B1B1D),
    scrim: Color(0xFF000000),
    entries: EntryPalette.dark,
  );

  EntryTint tint(EntryColor color) => entries[color]!;

  /// The trading-card color on the full-screen QR display. It always uses the
  /// light-mode saturated tone so the white text stays readable.
  static Color displayCardColor(EntryColor color) =>
      EntryPalette.light[color]!.solid;

  /// The soft tile color on the trading card, also fixed to light mode.
  static Color displayTileColor(EntryColor color) =>
      EntryPalette.light[color]!.soft;

  @override
  AppColors copyWith({
    Color? bg,
    Color? surface,
    Color? surface2,
    Color? ink,
    Color? onInk,
    Color? line,
    Color? ink2,
    Color? ink3,
    Color? accentSoft,
    Color? success,
    Color? successSoft,
    Color? danger,
    Color? dangerSoft,
    Color? scrim,
    Map<EntryColor, EntryTint>? entries,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      ink: ink ?? this.ink,
      onInk: onInk ?? this.onInk,
      line: line ?? this.line,
      ink2: ink2 ?? this.ink2,
      ink3: ink3 ?? this.ink3,
      accentSoft: accentSoft ?? this.accentSoft,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      scrim: scrim ?? this.scrim,
      entries: entries ?? this.entries,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return t < 0.5 ? this : other;
  }
}

extension AppColorsContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
