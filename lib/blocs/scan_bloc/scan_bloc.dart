import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_event.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/qr_import_service.dart';

class ScanBloc extends Bloc<ScanEvent, ScanState> {
  ScanBloc({required QrImportService importService})
    : _importService = importService,
      super(const ScanState.initial()) {
    on<ScanQrDetected>(_onQrDetected);
    on<ScanGalleryRequested>(_onGalleryRequested);
    on<ScanReset>((event, emit) => emit(const ScanState.initial()));
  }

  final QrImportService _importService;

  void _onQrDetected(ScanQrDetected event, Emitter<ScanState> emit) {
    // The camera keeps reporting the same code until the screen is covered.
    if (state is! ScanInitial && state is! ScanError) return;
    if (event.raw.isEmpty) return;
    emit(ScanState.success(payload: event.raw));
  }

  Future<void> _onGalleryRequested(
    ScanGalleryRequested event,
    Emitter<ScanState> emit,
  ) async {
    if (state is ScanLoading || state is ScanSuccess) return;
    emit(const ScanState.loading());
    try {
      final payload = await _importService.pickAndDecode();
      emit(
        payload == null
            ? const ScanState.initial()
            : ScanState.success(payload: payload),
      );
    } on PlatformServiceException catch (e) {
      emit(
        ScanState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not open your gallery.',
          ),
        ),
      );
    } on QrDecodeException catch (e) {
      emit(
        ScanState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'No QR code found in that image.',
          ),
        ),
      );
    }
  }
}
