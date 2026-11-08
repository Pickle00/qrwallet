import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';

/// Close button, title and flashlight toggle on the dark scanner screen.
class ScanTopBar extends StatelessWidget {
  const ScanTopBar({super.key, required this.onToggleTorch});

  final VoidCallback onToggleTorch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.v8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppIconButton(
            icon: AppIcons.x20,
            tooltip: 'Close',
            diameter: AppSizes.iconButtonLg,
            background: AppColors.displayLine,
            iconColor: AppColors.displayInk,
            onPressed: () => context.pop(),
          ),
          Text(
            'Scan QR',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.displayInk),
          ),
          AppIconButton(
            icon: AppIcons.zap20,
            tooltip: 'Toggle flashlight',
            diameter: AppSizes.iconButtonLg,
            background: AppColors.displayLine,
            iconColor: AppColors.displayInk,
            onPressed: onToggleTorch,
          ),
        ],
      ),
    );
  }
}
