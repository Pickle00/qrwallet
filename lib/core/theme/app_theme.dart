import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_typography.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(Brightness.light, AppColors.light);

  static ThemeData dark() => _build(Brightness.dark, AppColors.dark);

  static ThemeData _build(Brightness brightness, AppColors colors) {
    final ink = colors.ink;
    final onInk = colors.onInk;
    final surface = colors.surface;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: ink,
      onPrimary: onInk,
      secondary: ink,
      onSecondary: onInk,
      error: colors.danger,
      onError: onInk,
      errorContainer: colors.dangerSoft,
      onErrorContainer: colors.danger,
      surface: surface,
      onSurface: ink,
      onSurfaceVariant: colors.ink2,
      surfaceContainerLow: surface,
      surfaceContainerHighest: colors.surface2,
      outline: colors.line,
      outlineVariant: colors.line,
      scrim: colors.scrim,
    );

    final textTheme = AppTypography.textTheme.apply(
      bodyColor: ink,
      displayColor: ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.bg,
      canvasColor: colors.bg,
      fontFamily: AppTypography.sans,
      textTheme: textTheme,
      extensions: [colors],
      splashFactory: InkRipple.splashFactory,
      highlightColor: Colors.transparent,
      dividerColor: colors.line,
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.bg,
        modalBackgroundColor: colors.bg,
        modalBarrierColor: colors.scrim.withValues(
          alpha: AppColors.sheetScrimOpacity,
        ),
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheetTop),
        clipBehavior: Clip.antiAlias,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: onInk),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadii.circular(AppRadii.lg),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadii.circular(AppRadii.r24),
        ),
      ),
    );
  }
}
