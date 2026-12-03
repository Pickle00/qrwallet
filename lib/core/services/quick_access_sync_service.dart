import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

/// Keeps the Android quick-access features in step with the saved entries:
/// the home-screen widgets and the app icon's long-press shortcuts.
///
/// Widgets cannot run Dart, so after every change to the entries this hands
/// the unprotected ones to the Android side, which keeps them encrypted and
/// draws each QR itself when a widget refreshes. No QR image is ever written
/// to disk. The same entries feed the pinned-entry shortcuts. Each widget shows the entries chosen for it (see
/// [saveSelection]), or the pinned ones until a choice is made. Protected
/// entries never reach the widgets.
class QuickAccessSyncService {
  QuickAccessSyncService({required EntriesRepo repo}) : _repo = repo;

  final EntriesRepo _repo;
  StreamSubscription<void>? _subscription;
  String? _lastSignature;

  static const MethodChannel _channel = MethodChannel(
    'com.callmepickle.qrwallet/widgets',
  );
  static const String _logName = 'qrwallet.widgets';

  /// Starts following the entries. Safe to call more than once.
  void start() {
    _subscription ??= _repo
        .watchEntries()
        .asyncMap(_sync)
        .listen(
          (_) {},
          onError: (Object error, StackTrace stackTrace) => _log(
            'Could not follow the entries for the widgets',
            error,
            stackTrace,
          ),
        );
  }

  /// Entry ids chosen for one widget, or null while it follows the pinned ones.
  Future<List<int>?> readSelection(int widgetId) async {
    try {
      final stored = await _channel.invokeListMethod<int>('readSelection', {
        'widgetId': widgetId,
      });
      return stored;
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Could not read the widget');
    }
  }

  /// Chooses which entries one widget shows, then redraws the widgets.
  Future<void> saveSelection(int widgetId, List<int> entryIds) async {
    try {
      await _channel.invokeMethod<void>('saveSelection', {
        'widgetId': widgetId,
        'entryIds': entryIds,
      });
    } on PlatformException catch (e) {
      throw PlatformServiceException(
        e.message ?? 'Could not update the widget',
      );
    }
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _sync(List<EntryModel> entries) async {
    final shown = entries.where((entry) => !entry.protected).toList();
    final json = jsonEncode([for (final entry in shown) _item(entry)]);
    // Edits that change nothing the widgets show leave them as they are.
    if (json == _lastSignature) return;

    try {
      await _channel.invokeMethod<void>('syncEntries', {'entries': json});
      _lastSignature = json;
    } on PlatformException catch (e, st) {
      _log('Could not update the widgets', e, st);
    } on MissingPluginException catch (e, st) {
      // Not running on Android, so there are no widgets to update.
      _log('No widget support on this platform', e, st);
    }
  }

  Map<String, Object?> _item(EntryModel entry) {
    final light = AppColors.light.tint(entry.color);
    final dark = AppColors.dark.tint(entry.color);
    return {
      'id': entry.id,
      'name': entry.name,
      'emoji': entry.emoji,
      'initials': entryInitials(entry.name),
      'kind': entry.kind.name,
      'pinned': entry.pinned,
      'subtitle': kindLabel(entry.kind),
      'tileLight': light.soft.toARGB32(),
      'tileDark': dark.soft.toARGB32(),
      'accentLight': light.solid.toARGB32(),
      'accentDark': dark.solid.toARGB32(),
      // Only QR entries are drawn by the widgets, so only they carry content.
      'payload': entry.kind == EntryKind.qr ? entry.payload : null,
    };
  }

  void _log(String message, Object error, StackTrace stackTrace) {
    developer.log(
      message,
      name: _logName,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
