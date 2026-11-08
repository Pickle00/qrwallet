import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';

/// Close button, brightness status chip and more-options button.
class DisplayTopBar extends StatelessWidget {
  const DisplayTopBar({super.key, required this.onMore});

  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.v8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppIconButton(
            icon: AppIcons.x20,
            tooltip: 'Close',
            diameter: AppSizes.iconButtonLg,
            background: colors.surface,
            onPressed: () => context.pop(),
          ),
          const Flexible(child: _BrightnessChip()),
          AppIconButton(
            icon: AppIcons.more20,
            tooltip: 'More options',
            diameter: AppSizes.iconButtonLg,
            background: colors.surface,
            onPressed: onMore,
          ),
        ],
      ),
    );
  }
}

class _BrightnessChip extends StatelessWidget {
  const _BrightnessChip();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      height: AppSizes.pillHeight,
      padding: const EdgeInsets.only(
        left: AppSpacing.v10,
        right: AppSpacing.v12,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r17),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ExcludeSemantics(child: AppIcon(AppIcons.sun15)),
          const SizedBox(width: AppSpacing.v6),
          Flexible(
            child: Text(
              'Max brightness · Screen on',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}
