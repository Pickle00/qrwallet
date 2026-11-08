import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan_event.freezed.dart';

@freezed
sealed class ScanEvent with _$ScanEvent {
  /// The camera read a QR code.
  const factory ScanEvent.qrDetected({required String raw}) = ScanQrDetected;

  /// The user asked to read a QR from a gallery image.
  const factory ScanEvent.galleryRequested() = ScanGalleryRequested;

  /// Back to scanning after the result has been handled.
  const factory ScanEvent.reset() = ScanReset;
}
