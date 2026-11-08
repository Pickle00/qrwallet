import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_state.freezed.dart';

@freezed
sealed class AppLockState with _$AppLockState {
  const factory AppLockState.initial() = AppLockInitial;
  const factory AppLockState.loading() = AppLockLoading;

  /// [locked] is true until the owner passes the biometric check.
  const factory AppLockState.success({required bool locked}) = AppLockSuccess;

  const factory AppLockState.error({required String error}) = AppLockError;
}
