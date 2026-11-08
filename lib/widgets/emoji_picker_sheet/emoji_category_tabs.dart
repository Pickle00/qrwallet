import 'package:flutter/material.dart';
import 'package:qrwallet/core/data/emoji_catalog.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_typography.dart';

/// Shortcut pills above the emoji grid; each jumps to its emoji's row.
class EmojiCategoryTabs extends StatelessWidget {
  const EmojiCategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final char in emojiCategoryTabs)
          _CategoryTab(
            char: char,
            isSelected: char == selected,
            onTap: () => onSelected(char),
          ),
      ],
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({
    required this.char,
    required this.isSelected,
    required this.onTap,
  });

  final String char;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;

    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Jump to $char',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: AppSizes.categoryTabWidth,
          height: AppSizes.minTapTarget,
          child: Center(
            child: Material(
              color: isSelected ? scheme.primary : colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadii.circular(AppRadii.r18),
                side: isSelected
                    ? BorderSide.none
                    : BorderSide(
                        color: colors.line,
                        width: AppSizes.borderWidth,
                      ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  width: AppSizes.categoryTabWidth,
                  height: AppSizes.categoryTabHeight,
                  child: Center(
                    child: Text(
                      char,
                      style: AppTypography.emoji(AppSizes.emojiTab),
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
