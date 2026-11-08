import 'package:flutter/material.dart';
import 'package:qrwallet/core/data/emoji_catalog.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_row.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// Emoji matching the search text, laid out like the main grid.
class EmojiSearchResults extends StatelessWidget {
  const EmojiSearchResults({
    super.key,
    required this.results,
    required this.selected,
    required this.onSelected,
  });

  final List<EmojiItem> results;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.l),
        child: Text(
          'No emoji match your search.',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: context.appColors.ink2),
        ),
      );
    }

    final label = results.length == 1
        ? '1 result'
        : '${results.length} results';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(label),
        const SizedBox(height: AppSpacing.v10),
        for (
          var start = 0;
          start < results.length;
          start += AppSizes.emojiColumns
        ) ...[
          if (start > 0) const SizedBox(height: AppSpacing.v10),
          EmojiRow(
            items: results.sublist(
              start,
              (start + AppSizes.emojiColumns).clamp(0, results.length),
            ),
            selected: selected,
            onSelected: onSelected,
          ),
        ],
      ],
    );
  }
}
