import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_event.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_bloc.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_event.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_state.dart';
import 'package:qrwallet/models/app_theme_mode.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_router.dart';
import 'package:qrwallet/core/theme/app_theme.dart';
import 'package:qrwallet/core/utils/settings_display_utils.dart';
import 'package:qrwallet/widgets/app_lock_gate.dart';

class QrWalletApp extends StatelessWidget {
  const QrWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AppLockBloc>()..add(const AppLockEvent.started()),
        ),
        BlocProvider(
          create: (_) => sl<ThemeBloc>()..add(const ThemeEvent.started()),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        // Until the choice loads, the default (light) look stays on screen.
        builder: (context, state) => MaterialApp.router(
          title: 'QR Wallet',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: flutterThemeMode(
            state is ThemeSuccess ? state.themeMode : AppThemeMode.light,
          ),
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
      ),
    );
  }
}
