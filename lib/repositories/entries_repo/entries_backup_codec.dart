import 'dart:convert';

import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_model.dart';

/// Reads and writes the backup file: a JSON document with a format version and
/// the list of entries.
abstract final class EntriesBackupCodec {
  static const int version = 1;
  static const String _versionKey = 'version';
  static const String _entriesKey = 'entries';

  static String encode(List<EntryModel> entries) {
    final drafts = entries.map(
      (entry) => EntryDraftModel(
        name: entry.name,
        emoji: entry.emoji,
        color: entry.color,
        payload: entry.payload,
        kind: entry.kind,
        group: entry.group,
        pinned: entry.pinned,
        protected: entry.protected,
      ).toJson(),
    );
    return const JsonEncoder.withIndent(
      '  ',
    ).convert({_versionKey: version, _entriesKey: drafts.toList()});
  }

  static List<EntryDraftModel> decode(String text) {
    try {
      final json = jsonDecode(text);
      if (json is! Map<String, dynamic> ||
          json[_versionKey] != version ||
          json[_entriesKey] is! List) {
        throw const BackupFormatException('Not a QR Wallet backup');
      }
      return (json[_entriesKey] as List)
          .map((item) => EntryDraftModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FormatException catch (e) {
      throw BackupFormatException(e.message);
    } on TypeError catch (e) {
      throw BackupFormatException(e.toString());
    } on ArgumentError catch (e) {
      // An unknown enum value in an entry.
      throw BackupFormatException(e.toString());
    }
  }
}
