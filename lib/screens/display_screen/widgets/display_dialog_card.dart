import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_shadows.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';
import 'package:qrwallet/widgets/entry_tile.dart';

/// Card shown by [DisplayOverlay] for link and text entries: the entry's tile
/// and name with a more-options button on top, then its content. The content
/// scrolls when the screen is too short to show all of it.
class DisplayDialogCard extends StatelessWidget {
  const DisplayDialogCard({
    super.key,
    required this.entry,
    required this.available,
    required this.onMore,
    required this.contentSpacing,
    required this.buildContent,
  });

  final EntryModel entry;

  /// The room the overlay leaves for the card.
  final BoxConstraints available;
  final VoidCallback onMore;
  final double contentSpacing;

  /// Builds the content under the header for an inner width of `innerWidth`.
  final List<Widget> Function(BuildContext context, double innerWidth)
  buildContent;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final width = math.min(available.maxWidth, AppSizes.displayContentWidth);
    final innerWidth = width - AppSpacing.v18 * 2;

    return Container(
      width: width,
      constraints: BoxConstraints(maxHeight: available.maxHeight),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r32),
        boxShadow: AppShadows.tradingCard,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.v18,
              AppSpacing.v18,
              AppSpacing.v10,
              AppSpacing.v10,
            ),
            child: Row(
              children: [
                EntryTile(
                  emoji: entry.emoji,
                  name: entry.name,
                  color: entry.color,
                  size: EntryTileSize.card,
                ),
                const SizedBox(width: AppSpacing.v12),
                Expanded(
                  child: Text(
                    entry.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                AppIconButton(
                  icon: AppIcons.more20,
                  tooltip: 'More options',
                  diameter: AppSizes.iconButtonSm,
                  background: colors.bg,
                  onPressed: onMore,
                ),
              ],
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.v18,
                AppSpacing.v4,
                AppSpacing.v18,
                AppSpacing.v18,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final (index, child) in buildContent(
                    context,
                    innerWidth,
                  ).indexed) ...[
                    if (index > 0) SizedBox(height: contentSpacing),
                    child,
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
