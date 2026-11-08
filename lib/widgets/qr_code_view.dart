import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';

/// A QR code drawn from [data], black on white at any size.
class QrCodeView extends StatelessWidget {
  const QrCodeView({
    super.key,
    required this.data,
    required this.size,
    required this.semanticLabel,
  });

  final String data;
  final double size;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return QrImageView(
      data: data,
      size: size,
      padding: EdgeInsets.zero,
      backgroundColor: AppColors.qrCard,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
      semanticsLabel: semanticLabel,
      eyeStyle: const QrEyeStyle(
        eyeShape: QrEyeShape.square,
        color: AppColors.qrInk,
      ),
      dataModuleStyle: const QrDataModuleStyle(
        dataModuleShape: QrDataModuleShape.square,
        color: AppColors.qrInk,
      ),
      errorStateBuilder: (context, error) => SizedBox.square(
        dimension: size,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s),
            child: Text(
              'This is too long to draw as a QR code.',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.qrInk),
            ),
          ),
        ),
      ),
    );
  }
}
