import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

/// Keeps the Android home-screen widgets in step with the pinned entries.
///
/// Widgets cannot run Dart, so after every change to the entries this writes
/// the pinned ones as JSON into the widget storage, with one PNG per QR, and
/// asks each widget to redraw. Protected entries never reach the widgets.
class WidgetSyncService {
  WidgetSyncService({required EntriesRepo repo}) : _repo = repo;

  final EntriesRepo _repo;
  StreamSubscription<void>? _subscription;
  String? _lastSignature;

  static const String _entriesKey = 'widget_entries';
  static const String _qrKeysKey = 'widget_qr_keys';
  static const String _logName = 'qrwallet.widgets';

  /// Fully qualified names of the widget providers declared in the manifest.
  static const List<String> _providers = [
    'com.callmepickle.qrwallet.widget.SquareWidgetProvider',
    'com.callmepickle.qrwallet.widget.ListWidgetProvider',
    'com.callmepickle.qrwallet.widget.WideWidgetProvider',
    'com.callmepickle.qrwallet.widget.LargeWidgetProvider',
  ];

  // The QR image is a square with a white margin around the code, so the
  // widget can scale it without drawing a quiet zone itself.
  static const double _qrImageSide = 640;
  static const double _qrImageMargin = 56;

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

  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _sync(List<EntryModel> entries) async {
    final shown = entries
        .where((entry) => entry.pinned && !entry.protected)
        .toList();
    final signature = jsonEncode([for (final entry in shown) entry.toJson()]);
    // Unpinned or unrelated edits leave the widgets as they are.
    if (signature == _lastSignature) return;

    try {
      final items = <Map<String, Object?>>[];
      final qrKeys = <String>[];
      for (final entry in shown) {
        String? qrPath;
        if (entry.kind == EntryKind.qr) {
          final png = await _renderQr(entry.payload);
          if (png != null) {
            final key = 'widget_qr_${entry.id}';
            qrPath = await HomeWidget.saveFile(key, png, extension: 'png');
            qrKeys.add(key);
          }
        }
        items.add(_item(entry, qrPath));
      }
      await HomeWidget.saveWidgetData<String>(_entriesKey, jsonEncode(items));
      await _dropStaleImages(keep: qrKeys);
      await Future.wait(
        _providers.map(
          (provider) => HomeWidget.updateWidget(qualifiedAndroidName: provider),
        ),
      );
      _lastSignature = signature;
    } on PlatformException catch (e, st) {
      _log('Could not update the widgets', e, st);
    } on Exception catch (e, st) {
      _log('Could not update the widgets', e, st);
    }
  }

  Map<String, Object?> _item(EntryModel entry, String? qrPath) {
    final light = AppColors.light.tint(entry.color);
    final dark = AppColors.dark.tint(entry.color);
    return {
      'id': entry.id,
      'name': entry.name,
      'emoji': entry.emoji,
      'initials': entryInitials(entry.name),
      'kind': entry.kind.name,
      'subtitle': kindLabel(entry.kind),
      'tileLight': light.soft.toARGB32(),
      'tileDark': dark.soft.toARGB32(),
      'accentLight': light.solid.toARGB32(),
      'accentDark': dark.solid.toARGB32(),
      'qrPath': qrPath,
    };
  }

  /// Deletes the images of entries that are no longer shown.
  Future<void> _dropStaleImages({required List<String> keep}) async {
    final stored = await HomeWidget.getWidgetData<String>(_qrKeysKey);
    final previous = stored == null
        ? <String>[]
        : (jsonDecode(stored) as List).cast<String>();
    for (final key in previous.where((key) => !keep.contains(key))) {
      await HomeWidget.saveWidgetData<String>(key, null);
    }
    await HomeWidget.saveWidgetData<String>(_qrKeysKey, jsonEncode(keep));
  }

  /// PNG of the QR for [payload], or null when it is too long to draw.
  Future<Uint8List?> _renderQr(String payload) async {
    final validation = QrValidator.validate(
      data: payload,
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
    );
    final code = validation.qrCode;
    if (!validation.isValid || code == null) return null;
    final painter = QrPainter.withQr(
      qr: code,
      eyeStyle: const QrEyeStyle(
        eyeShape: QrEyeShape.square,
        color: AppColors.qrInk,
      ),
      dataModuleStyle: const QrDataModuleStyle(
        dataModuleShape: QrDataModuleShape.square,
        color: AppColors.qrInk,
      ),
    );

    final recorder = PictureRecorder();
    final canvas = Canvas(recorder)
      ..drawRect(
        const Rect.fromLTWH(0, 0, _qrImageSide, _qrImageSide),
        Paint()..color = AppColors.qrCard,
      )
      ..translate(_qrImageMargin, _qrImageMargin);
    painter.paint(canvas, const Size.square(_qrImageSide - 2 * _qrImageMargin));
    final image = await recorder.endRecording().toImage(
      _qrImageSide.toInt(),
      _qrImageSide.toInt(),
    );
    final data = await image.toByteData(format: ImageByteFormat.png);
    return data?.buffer.asUint8List();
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
