import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Semantics(
      toggled: value,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: () => onChanged(!value),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: SizedBox(
          height: AppSizes.minTapTarget,
          child: Center(
            child: AnimatedContainer(
              duration: AppMotion.short,
              curve: AppMotion.standard,
              width: AppSizes.switchWidth,
              height: AppSizes.switchHeight,
              padding: const EdgeInsets.all(AppSpacing.v3),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              decoration: BoxDecoration(
                color: value ? colors.success : colors.surface2,
                borderRadius: AppRadii.circular(AppRadii.r14),
              ),
              child: Container(
                width: AppSizes.switchKnob,
                height: AppSizes.switchKnob,
                decoration: const BoxDecoration(
                  color: AppColors.qrCard,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
