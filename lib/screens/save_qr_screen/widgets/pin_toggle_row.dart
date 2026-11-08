import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/app_switch.dart';

/// "Pin to top" switch with its explanation.
class PinToggleRow extends StatelessWidget {
  const PinToggleRow({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.v14,
        vertical: AppSpacing.v12,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r20),
        border: Border.all(color: colors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.tile,
            height: AppSizes.tile,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: AppRadii.circular(AppRadii.md),
            ),
            child: const ExcludeSemantics(child: AppIcon(AppIcons.pin20)),
          ),
          const SizedBox(width: AppSpacing.v12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pin to top', style: textTheme.titleMedium),
                Text(
                  'Shown on widget and shortcuts',
                  style: textTheme.bodyMedium?.copyWith(color: colors.ink2),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.v12),
          AppSwitch(
            value: value,
            onChanged: onChanged,
            semanticLabel: 'Pin to top',
          ),
        ],
      ),
    );
  }
}
