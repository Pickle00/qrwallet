import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/widgets/entry_tile.dart';

/// "Choose icon" row showing the current tile and a Change button.
class EntryIconRow extends StatelessWidget {
  const EntryIconRow({
    super.key,
    required this.emoji,
    required this.name,
    required this.color,
    required this.onChange,
  });

  final String? emoji;
  final String name;
  final EntryColor color;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;
    final radius = AppRadii.circular(AppRadii.lg);

    return Semantics(
      button: true,
      label: 'Choose icon',
      excludeSemantics: true,
      onTap: onChange,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: colors.line, width: AppSizes.borderWidth),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onChange,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.v10,
              AppSpacing.v10,
              AppSpacing.v14,
              AppSpacing.v10,
            ),
            child: Row(
              children: [
                EntryTile(
                  emoji: emoji,
                  name: name,
                  color: color,
                  size: EntryTileSize.form,
                ),
                const SizedBox(width: AppSpacing.v12),
                Expanded(
                  child: Text(
                    'Choose icon',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  height: AppSizes.chipHeightSm,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.v12,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.surface2,
                    borderRadius: AppRadii.circular(AppRadii.lg),
                  ),
                  child: Text('Change', style: textTheme.labelMedium),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
