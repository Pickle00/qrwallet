import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qrwallet/app.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/services/widget_sync_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  configureDependencies();
  sl<WidgetSyncService>().start();
  runApp(const QrWalletApp());
}
