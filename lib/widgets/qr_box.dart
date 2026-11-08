import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/widgets/qr_code_view.dart';

/// White rounded card with a QR code centered inside.
class QrBox extends StatelessWidget {
  const QrBox({
    super.key,
    required this.data,
    required this.boxSize,
    required this.codeSize,
    required this.radius,
    required this.semanticLabel,
  });

  final String data;
  final double boxSize;
  final double codeSize;
  final double radius;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boxSize,
      height: boxSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.qrCard,
        borderRadius: AppRadii.circular(radius),
        border: Border.all(
          color: context.appColors.line,
          width: AppSizes.borderWidth,
        ),
      ),
      child: QrCodeView(
        data: data,
        size: codeSize,
        semanticLabel: semanticLabel,
      ),
    );
  }
}
