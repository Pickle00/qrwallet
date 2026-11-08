import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_color.dart';

enum EntryTileSize {
  compact(AppSizes.tileSm, AppRadii.md, AppSizes.emojiSm),
  standard(AppSizes.tile, AppRadii.md, AppSizes.emojiSm),
  form(AppSizes.tileLg, AppRadii.r14, AppSizes.emojiMd),
  card(AppSizes.tileLg, AppRadii.lg, AppSizes.emojiMd),
  hero(AppSizes.tileXl, AppRadii.lg, AppSizes.emojiLg);

  const EntryTileSize(this.dimension, this.radius, this.glyph);

  final double dimension;
  final double radius;
  final double glyph;
}

/// Rounded tile showing an entry's emoji, or its initials when it has none.
/// Decorative: the entry name is always read from the text beside it.
class EntryTile extends StatelessWidget {
  const EntryTile({
    super.key,
    required this.emoji,
    required this.name,
    required this.color,
    this.size = EntryTileSize.standard,
    this.background,
    this.foreground,
  });

  final String? emoji;
  final String name;
  final EntryColor color;
  final EntryTileSize size;

  /// Overrides the tile color, for surfaces that do not follow the theme.
  final Color? background;

  /// Overrides the initials color to match [background].
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;
    final glyph = emoji;

    return ExcludeSemantics(
      child: Container(
        width: size.dimension,
        height: size.dimension,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background ?? colors.tint(color).soft,
          borderRadius: AppRadii.circular(size.radius),
        ),
        child: glyph != null
            ? Text(glyph, style: AppTypography.emoji(size.glyph))
            : Text(
                entryInitials(name),
                style:
                    (size == EntryTileSize.hero
                            ? textTheme.titleLarge
                            : textTheme.titleMedium)
                        ?.copyWith(color: foreground),
              ),
      ),
    );
  }
}
