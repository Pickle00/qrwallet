import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';

enum AppButtonVariant { primary, secondary, surface }

/// Pill button that fills the width it is given. Pass a null [onPressed] to
/// disable it.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppIcons? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;
    final enabled = onPressed != null;

    final (background, content) = switch (variant) {
      AppButtonVariant.primary => (scheme.primary, scheme.onPrimary),
      AppButtonVariant.secondary => (colors.surface2, colors.ink),
      AppButtonVariant.surface => (colors.surface, colors.ink),
    };
    final fill = enabled
        ? background
        : scheme.onSurface.withValues(
            alpha: AppColors.disabledBackgroundOpacity,
          );
    final foreground = enabled
        ? content
        : scheme.onSurface.withValues(alpha: AppColors.disabledContentOpacity);

    return SizedBox(
      height: AppSizes.buttonHeight,
      child: Material(
        color: fill,
        borderRadius: AppRadii.circular(AppRadii.r26),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: icon == null ? AppSpacing.v26 : AppSpacing.v22,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  AppIcon(icon!, color: foreground),
                  const SizedBox(width: AppSpacing.s),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: foreground),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
