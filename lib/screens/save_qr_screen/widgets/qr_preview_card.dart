import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/qr_box.dart';

/// Shows the QR as it will be displayed, so the user can check it.
class QrPreviewCard extends StatelessWidget {
  const QrPreviewCard({super.key, required this.payload});

  final String payload;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.m),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r24),
        border: Border.all(color: colors.line, width: AppSizes.borderWidth),
      ),
      child: Column(
        children: [
          QrBox(
            data: payload,
            boxSize: AppSizes.qrSaveBox,
            codeSize: AppSizes.qrSaveCode,
            radius: AppRadii.r18,
            semanticLabel: 'QR code preview',
          ),
          const SizedBox(height: AppSpacing.v10),
          Text(
            'Looks right? This is what you will show.',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.ink2),
          ),
        ],
      ),
    );
  }
}
