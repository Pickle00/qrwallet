import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';

/// Headline and hint under the viewfinder.
class ScanCaption extends StatelessWidget {
  const ScanCaption({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl + AppSpacing.v8,
      ),
      child: Column(
        children: [
          Text(
            'Point at any QR code',
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(color: AppColors.displayInk),
          ),
          const SizedBox(height: AppSpacing.v6),
          Text(
            'We read the code and redraw it cleanly, so it stays sharp at any '
            'size.',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.displayInk2),
          ),
        ],
      ),
    );
  }
}
