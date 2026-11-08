import 'package:characters/characters.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';

String groupLabel(EntryGroup group) => switch (group) {
  EntryGroup.pay => 'Pay',
  EntryGroup.social => 'Social',
  EntryGroup.other => 'Other',
};

/// Tab label for a group filter, where null is the "All" tab.
String groupFilterLabel(EntryGroup? group) =>
    group == null ? 'All' : groupLabel(group);

String colorLabel(EntryColor color) => switch (color) {
  EntryColor.slate => 'Slate',
  EntryColor.red => 'Red',
  EntryColor.orange => 'Orange',
  EntryColor.green => 'Green',
  EntryColor.teal => 'Teal',
  EntryColor.blue => 'Blue',
  EntryColor.purple => 'Purple',
  EntryColor.pink => 'Pink',
};

String kindLabel(EntryKind kind) => switch (kind) {
  EntryKind.qr => 'QR code',
  EntryKind.link => 'Link',
  EntryKind.text => 'Text details',
};

/// Host of a link payload without `www.`, or null when it has no valid host.
String? linkHost(String payload) {
  final text = payload.trim();
  final uri = Uri.tryParse(text);
  var host = uri?.host ?? '';
  if (host.isEmpty) host = Uri.tryParse('https://$text')?.host ?? '';
  if (host.isEmpty || !host.contains('.')) return null;
  return host.startsWith('www.') ? host.substring(4) : host;
}

/// A link without its scheme and trailing slash, as shown in previews.
String displayLink(String payload) {
  final text = payload.trim().replaceFirst(
    RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://'),
    '',
  );
  return text.endsWith('/') ? text.substring(0, text.length - 1) : text;
}

/// Secondary line under an entry's name, such as `Link · paypal.me`.
String entrySubtitle(EntryModel entry) {
  if (entry.kind != EntryKind.link) return kindLabel(entry.kind);
  final host = linkHost(entry.payload);
  return host == null
      ? kindLabel(entry.kind)
      : '${kindLabel(entry.kind)} · $host';
}

/// Small-caps line on the full-screen card, such as `PAY · QR CODE`.
String entryCaption(EntryModel entry) =>
    '${groupLabel(entry.group)} · ${kindLabel(entry.kind)}'.toUpperCase();

/// Up to two leading letters of the name, used when an entry has no emoji.
String entryInitials(String name) {
  final words = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) return '?';
  final letters = words.length == 1
      ? words.first.characters.take(2).toString()
      : words.take(2).map((word) => word.characters.first).join();
  return letters.toUpperCase();
}

/// Splits a name into at most two watermark lines: everything but the last
/// word, then the last word.
List<String> watermarkLines(String name) {
  final words = name
      .trim()
      .toUpperCase()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.length < 2) return words;
  return [words.sublist(0, words.length - 1).join(' '), words.last];
}
