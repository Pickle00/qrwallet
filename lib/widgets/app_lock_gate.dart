import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_event.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_state.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/locked_view.dart';

/// Keeps [child] hidden behind a lock page until the owner passes the
/// biometric check, when the app lock is on. The child stays built so the
/// navigation stack survives the check.
class AppLockGate extends StatelessWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppLockBloc, AppLockState>(
      // A failed check keeps the lock page up and only shows a message.
      listenWhen: (previous, current) =>
          previous is AppLockSuccess && current is AppLockError,
      listener: (context, state) {
        if (state is AppLockError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      buildWhen: (previous, current) =>
          !(previous is AppLockSuccess && current is AppLockError),
      builder: (context, state) {
        final unlocked = state is AppLockSuccess && !state.locked;
        return Stack(
          children: [
            Visibility(visible: unlocked, maintainState: true, child: child),
            if (state is AppLockSuccess && state.locked)
              Positioned.fill(
                child: LockedView(
                  title: 'QR Wallet is locked',
                  message: 'Unlock to see your saved QRs.',
                  onUnlock: () => context.read<AppLockBloc>().add(
                    const AppLockEvent.unlockRequested(),
                  ),
                ),
              )
            else if (state is AppLockError)
              Positioned.fill(
                child: Scaffold(
                  body: AppErrorView(
                    message: state.error,
                    onRetry: () => context.read<AppLockBloc>().add(
                      const AppLockEvent.started(),
                    ),
                  ),
                ),
              )
            else if (!unlocked)
              const Positioned.fill(
                child: Scaffold(body: AppLoadingIndicator()),
              ),
          ],
        );
      },
    );
  }
}
