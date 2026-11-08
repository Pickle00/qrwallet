import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/app_theme_mode.dart';

part 'theme_state.freezed.dart';

@freezed
sealed class ThemeState with _$ThemeState {
  const factory ThemeState.initial() = ThemeInitial;
  const factory ThemeState.loading() = ThemeLoading;
  const factory ThemeState.success({required AppThemeMode themeMode}) =
      ThemeSuccess;
  const factory ThemeState.error({required String error}) = ThemeError;
}
