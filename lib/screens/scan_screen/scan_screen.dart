import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_event.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/screens/scan_screen/widgets/scan_caption.dart';
import 'package:qrwallet/screens/scan_screen/widgets/scan_gallery_button.dart';
import 'package:qrwallet/screens/scan_screen/widgets/scan_top_bar.dart';
import 'package:qrwallet/screens/scan_screen/widgets/viewfinder.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ScanBloc>(),
      child: const _ScanView(),
    );
  }
}

class _ScanView extends StatefulWidget {
  const _ScanView();

  @override
  State<_ScanView> createState() => _ScanViewState();
}

class _ScanViewState extends State<_ScanView> {
  final MobileScannerController _camera = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  @override
  void dispose() {
    _camera.dispose();
    super.dispose();
  }

  void _onDetect(BuildContext context, BarcodeCapture capture) {
    final raw = capture.barcodes
        .map((barcode) => barcode.rawValue)
        .whereType<String>()
        .firstOrNull;
    if (raw != null) {
      context.read<ScanBloc>().add(ScanEvent.qrDetected(raw: raw));
    }
  }

  Future<void> _onState(BuildContext context, ScanState state) async {
    if (state is ScanSuccess) {
      final bloc = context.read<ScanBloc>();
      await context.push(AppRoutes.saveQr, extra: state.payload);
      // Back from the save screen (Rescan): scan again.
      if (!bloc.isClosed) bloc.add(const ScanEvent.reset());
    } else if (state is ScanError) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(state.error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ),
      child: BlocListener<ScanBloc, ScanState>(
        listener: _onState,
        child: Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.scanGradientTop,
                  AppColors.scanGradientBottom,
                ],
              ),
            ),
            child: SafeArea(
              child: AdaptiveBody(
                child: Column(
                  children: [
                    ScanTopBar(onToggleTorch: _camera.toggleTorch),
                    const Spacer(flex: 2),
                    Viewfinder(
                      controller: _camera,
                      onDetect: (capture) => _onDetect(context, capture),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const ScanCaption(),
                    const Spacer(flex: 3),
                    const ScanGalleryButton(),
                    const SizedBox(height: AppSpacing.l),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
