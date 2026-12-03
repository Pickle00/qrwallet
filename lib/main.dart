import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qrwallet/app.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/services/payload_cipher.dart';
import 'package:qrwallet/core/services/quick_access_sync_service.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  configureDependencies();
  await sl<PayloadCipher>().init();
  await sl<EntriesRepo>().encryptLegacyPayloads();
  sl<QuickAccessSyncService>().start();
  runApp(const QrWalletApp());
}
