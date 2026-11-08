import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan_state.freezed.dart';

@freezed
sealed class ScanState with _$ScanState {
  /// Waiting for a code.
  const factory ScanState.initial() = ScanInitial;

  /// A gallery image is being read.
  const factory ScanState.loading() = ScanLoading;

  /// A QR code was read; [payload] is its text.
  const factory ScanState.success({required String payload}) = ScanSuccess;

  const factory ScanState.error({required String error}) = ScanError;
}
