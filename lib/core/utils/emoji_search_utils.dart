import 'package:qrwallet/core/data/emoji_catalog.dart';

/// Emoji whose keywords start with any word of [query], in catalog order.
List<EmojiItem> searchEmojis(String query) {
  final words = query
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) return const [];
  return [
    for (final section in emojiSections)
      for (final item in section.items)
        if (words.every(
          (word) => item.keywords.any((keyword) => keyword.startsWith(word)),
        ))
          item,
  ];
}

/// Index of the flattened grid row (rows of [columns]) that holds [char],
/// counting rows across sections in order, or null when it is not in the
/// catalog.
int? emojiRowIndex(String char, {required int columns}) {
  var row = 0;
  for (final section in emojiSections) {
    final index = section.items.indexWhere((item) => item.char == char);
    if (index != -1) return row + index ~/ columns;
    row += (section.items.length / columns).ceil();
  }
  return null;
}
