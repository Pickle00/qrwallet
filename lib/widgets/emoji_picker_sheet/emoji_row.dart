import 'package:flutter/material.dart';
import 'package:qrwallet/core/data/emoji_catalog.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_cell.dart';

/// One row of the emoji grid, spread across the full width. A short last row
/// keeps its cells in the same columns as full rows.
class EmojiRow extends StatelessWidget {
  const EmojiRow({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
  });

  final List<EmojiItem> items;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var column = 0; column < AppSizes.emojiColumns; column++)
          if (column < items.length)
            EmojiCell(
              char: items[column].char,
              isSelected: items[column].char == selected,
              onTap: () => onSelected(items[column].char),
            )
          else
            const SizedBox.square(dimension: AppSizes.emojiCell),
      ],
    );
  }
}
