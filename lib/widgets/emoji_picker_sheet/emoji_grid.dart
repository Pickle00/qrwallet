import 'package:flutter/material.dart';
import 'package:qrwallet/core/data/emoji_catalog.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_row.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// Every bundled emoji in titled sections. Rows are keyed by their position so
/// the category tabs can scroll to them.
class EmojiGrid extends StatelessWidget {
  const EmojiGrid({
    super.key,
    required this.rowKeys,
    required this.selected,
    required this.onSelected,
  });

  final Map<int, GlobalKey> rowKeys;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    var rowIndex = 0;
    final children = <Widget>[];

    for (final section in emojiSections) {
      if (children.isNotEmpty) {
        children.add(const SizedBox(height: AppSpacing.l));
      }
      children
        ..add(SectionLabel(section.title))
        ..add(const SizedBox(height: AppSpacing.v10));

      final rows = (section.items.length / AppSizes.emojiColumns).ceil();
      for (var row = 0; row < rows; row++) {
        final start = row * AppSizes.emojiColumns;
        final end = (start + AppSizes.emojiColumns).clamp(
          0,
          section.items.length,
        );
        if (row > 0) children.add(const SizedBox(height: AppSpacing.v10));
        children.add(
          KeyedSubtree(
            key: rowKeys.putIfAbsent(rowIndex, GlobalKey.new),
            child: EmojiRow(
              items: section.items.sublist(start, end),
              selected: selected,
              onSelected: onSelected,
            ),
          ),
        );
        rowIndex++;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
