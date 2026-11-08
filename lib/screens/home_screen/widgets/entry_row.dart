import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/entry_tile.dart';

/// List row for an entry, tinted with the entry's color.
class EntryRow extends StatelessWidget {
  const EntryRow({
    super.key,
    required this.entry,
    required this.onTap,
    required this.onLongPress,
  });

  final EntryModel entry;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tint = colors.tint(entry.color);
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: tint.wash,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadii.circular(AppRadii.r20),
        side: BorderSide(color: tint.soft, width: AppSizes.borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.entryRowHeight),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.v14,
              AppSpacing.v12,
              AppSpacing.v12,
              AppSpacing.v12,
            ),
            child: Row(
              children: [
                EntryTile(
                  emoji: entry.emoji,
                  name: entry.name,
                  color: entry.color,
                ),
                const SizedBox(width: AppSpacing.v12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium,
                      ),
                      Text(
                        entrySubtitle(entry),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.ink2,
                        ),
                      ),
                    ],
                  ),
                ),
                AppIcon(AppIcons.chevron18, color: colors.ink3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
