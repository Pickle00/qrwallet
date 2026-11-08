import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// Round icon-only button. The visible circle keeps the design size while the
/// tap area is padded out to the minimum touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.diameter = AppSizes.iconButton,
    this.background,
    this.borderColor,
    this.iconColor,
  });

  final AppIcons icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double diameter;
  final Color? background;
  final Color? borderColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final side = borderColor == null
        ? BorderSide.none
        : BorderSide(color: borderColor!, width: AppSizes.borderWidth);

    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        onTap: onPressed,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: SizedBox.square(
            dimension: AppSizes.minTapTarget,
            child: Center(
              child: Material(
                color: background ?? Colors.transparent,
                shape: CircleBorder(side: side),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onPressed,
                  child: SizedBox.square(
                    dimension: diameter,
                    child: Center(
                      child: AppIcon(icon, color: iconColor ?? colors.ink),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
