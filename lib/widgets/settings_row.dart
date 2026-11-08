import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// One row of a settings group: an icon tile, a title with a hint under it,
/// and an optional trailing control. The whole row is tappable when [onTap] is
/// set. [leading] replaces the icon tile.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    this.icon,
    this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
  }) : assert(icon != null || leading != null);

  final AppIcons? icon;
  final Widget? leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Draws the row in the danger color, for actions that delete data.
  final bool destructive;

  /// Width taken by the leading tile and its gaps, so a divider can start
  /// under the text.
  static const double dividerInset =
      AppSpacing.v14 + AppSizes.settingsIconTile + AppSpacing.v12;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.v14,
          vertical: AppSpacing.v11,
        ),
        child: Row(
          children: [
            leading ?? _IconTile(icon: icon!, destructive: destructive),
            const SizedBox(width: AppSpacing.v12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(
                      color: destructive ? colors.danger : colors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: textTheme.bodyMedium?.copyWith(color: colors.ink2),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.v12),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.destructive});

  final AppIcons icon;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return ExcludeSemantics(
      child: Container(
        width: AppSizes.settingsIconTile,
        height: AppSizes.settingsIconTile,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: destructive ? colors.dangerSoft : colors.surface2,
          borderRadius: AppRadii.circular(AppRadii.r11),
        ),
        child: AppIcon(icon, color: destructive ? colors.danger : colors.ink),
      ),
    );
  }
}

/// Chevron shown at the end of a row that opens another screen.
class SettingsChevron extends StatelessWidget {
  const SettingsChevron({super.key});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AppIcon(AppIcons.chevron18, color: context.appColors.ink3),
    );
  }
}
