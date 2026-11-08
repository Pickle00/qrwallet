import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_bloc.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_event.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/settings_group.dart';
import 'package:qrwallet/widgets/settings_row.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';
import 'package:qrwallet/widgets/app_empty_state.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/app_screen_bar.dart';
import 'package:qrwallet/widgets/app_switch.dart';
import 'package:qrwallet/widgets/entry_tile.dart';

/// Pick which saved entries ask for biometrics before they are shown.
class ProtectedEntriesScreen extends StatelessWidget {
  const ProtectedEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<ProtectedEntriesBloc>()
            ..add(const ProtectedEntriesEvent.started()),
      child: const _ProtectedEntriesView(),
    );
  }
}

class _ProtectedEntriesView extends StatelessWidget {
  const _ProtectedEntriesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AdaptiveBody(
          child: Column(
            children: [
              const AppScreenBar(title: 'Protected entries'),
              Expanded(
                child: BlocConsumer<ProtectedEntriesBloc, ProtectedEntriesState>(
                  // A failed change keeps the list on screen and only shows a
                  // message.
                  listenWhen: (previous, current) =>
                      previous is ProtectedEntriesSuccess &&
                      current is ProtectedEntriesError,
                  listener: (context, state) {
                    if (state is ProtectedEntriesError) {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text(state.error)));
                    }
                  },
                  buildWhen: (previous, current) =>
                      !(previous is ProtectedEntriesSuccess &&
                          current is ProtectedEntriesError),
                  builder: (context, state) {
                    if (state is ProtectedEntriesSuccess) {
                      return _EntriesList(entries: state.entries);
                    }
                    if (state is ProtectedEntriesError) {
                      return AppErrorView(
                        message: state.error,
                        onRetry: () => context.read<ProtectedEntriesBloc>().add(
                          const ProtectedEntriesEvent.started(),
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

class _EntriesList extends StatelessWidget {
  const _EntriesList({required this.entries});

  final List<EntryModel> entries;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProtectedEntriesBloc>();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.v4,
        AppSpacing.gutter,
        AppSpacing.l,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Protected entries ask for your fingerprint or screen lock before '
            'they are shown. They also stay off your home-screen widgets.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: context.appColors.ink2),
          ),
          const SizedBox(height: AppSpacing.m),
          if (entries.isEmpty)
            AppEmptyState(
              icon: AppIcons.scan20,
              title: 'Nothing saved yet',
              message: 'Add a QR first, then come back to protect it.',
              onTap: () => context.pop(),
            )
          else
            SettingsGroup(
              label: 'Ask before showing',
              rows: [
                for (final entry in entries)
                  SettingsRow(
                    leading: EntryTile(
                      emoji: entry.emoji,
                      name: entry.name,
                      color: entry.color,
                      size: EntryTileSize.compact,
                    ),
                    title: entry.name,
                    subtitle: entrySubtitle(entry),
                    trailing: AppSwitch(
                      value: entry.protected,
                      semanticLabel: 'Protect ${entry.name}',
                      onChanged: (protected) => bloc.add(
                        ProtectedEntriesEvent.toggled(
                          id: entry.id,
                          protected: protected,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
