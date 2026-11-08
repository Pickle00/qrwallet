import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_bloc.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_event.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/screens/settings_screen/widgets/settings_list.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/app_screen_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SettingsBloc>()..add(const SettingsEvent.started()),
      child: const _SettingsView(),
    );
  }
}

String _noticeMessage(SettingsNotice notice) => switch (notice) {
  SettingsNotice.backupSaved => 'Backup saved',
  SettingsNotice.backupRestored => 'Backup restored',
  SettingsNotice.nothingToRestore =>
    'Everything in that backup is already here',
  SettingsNotice.dataDeleted => 'All saved QRs deleted',
};

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  void _onState(BuildContext context, SettingsState state) {
    final message = switch (state) {
      SettingsSuccess(:final notice?) => _noticeMessage(notice),
      SettingsError(:final error) => error,
      _ => null,
    };
    if (message == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AdaptiveBody(
          child: Column(
            children: [
              const AppScreenBar(title: 'Settings'),
              Expanded(
                child: BlocConsumer<SettingsBloc, SettingsState>(
                  listenWhen: (previous, current) =>
                      current is SettingsError ||
                      (current is SettingsSuccess && current.notice != null),
                  listener: _onState,
                  // A failed action keeps the settings on screen and only
                  // shows a message.
                  buildWhen: (previous, current) =>
                      !(previous is SettingsSuccess &&
                          current is SettingsError),
                  builder: (context, state) {
                    if (state is SettingsSuccess) {
                      return SettingsList(state: state);
                    }
                    if (state is SettingsError) {
                      return AppErrorView(
                        message: state.error,
                        onRetry: () => context.read<SettingsBloc>().add(
                          const SettingsEvent.started(),
                        ),
                      );
                    }
                    return const AppLoadingIndicator();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
