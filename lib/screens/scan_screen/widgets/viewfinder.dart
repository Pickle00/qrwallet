import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/screens/scan_screen/widgets/scan_line.dart';
import 'package:qrwallet/screens/scan_screen/widgets/viewfinder_corners.dart';

/// Live camera preview inside rounded corner brackets with a scan line.
class Viewfinder extends StatelessWidget {
  const Viewfinder({
    super.key,
    required this.controller,
    required this.onDetect,
  });

  final MobileScannerController controller;
  final void Function(BarcodeCapture capture) onDetect;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppSizes.viewfinder,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: AppRadii.circular(AppRadii.r22),
              child: MobileScanner(
                controller: controller,
                onDetect: onDetect,
                errorBuilder: (context, error) => const _CameraUnavailable(),
              ),
            ),
          ),
          const Positioned.fill(
            child: ViewfinderCorners(color: AppColors.displayInk),
          ),
          const ScanLine(),
        ],
      ),
    );
  }
}

class _CameraUnavailable extends StatelessWidget {
  const _CameraUnavailable();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Text(
          'Camera unavailable. Allow camera access to scan, or import an '
          'image from your gallery.',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.displayInk2),
        ),
      ),
    );
  }
}
