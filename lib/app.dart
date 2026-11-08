import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_event.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_router.dart';
import 'package:qrwallet/core/theme/app_theme.dart';
import 'package:qrwallet/widgets/app_lock_gate.dart';

class QrWalletApp extends StatelessWidget {
  const QrWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AppLockBloc>()..add(const AppLockEvent.started()),
      child: MaterialApp.router(
        title: 'QR Wallet',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        routerConfig: AppRouter.router,
        builder: (context, child) {
          final isLight = Theme.of(context).brightness == Brightness.light;
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value:
                (isLight
                        ? SystemUiOverlayStyle.dark
                        : SystemUiOverlayStyle.light)
                    .copyWith(
                      statusBarColor: Colors.transparent,
                      systemNavigationBarColor: Colors.transparent,
                      systemNavigationBarContrastEnforced: false,
                    ),
            child: AppLockGate(child: child!),
          );
        },
      ),
    );
  }
}
