import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_bloc.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_event.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_empty_state.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_form_scaffold.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/app_switch.dart';
import 'package:qrwallet/widgets/entry_tile.dart';
import 'package:qrwallet/widgets/settings_group.dart';
import 'package:qrwallet/widgets/settings_row.dart';

/// Opened when a home-screen widget is added or reconfigured: choose the
/// entries that widget shows.
class WidgetPickerScreen extends StatelessWidget {
  const WidgetPickerScreen({
    super.key,
    required this.widgetId,
    required this.qrOnly,
  });

  final int widgetId;

  /// True for widgets that only draw QR entries.
  final bool qrOnly;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WidgetPickerBloc>()
        ..add(WidgetPickerEvent.started(widgetId: widgetId, qrOnly: qrOnly)),
      child: _WidgetPickerView(qrOnly: qrOnly),
    );
  }
}

class _WidgetPickerView extends StatelessWidget {
  const _WidgetPickerView({required this.qrOnly});

  final bool qrOnly;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WidgetPickerBloc, WidgetPickerState>(
      listenWhen: (previous, current) =>
          current is WidgetPickerSavedState ||
          (previous is WidgetPickerSuccess && current is WidgetPickerError),
      listener: (context, state) {
        if (state is WidgetPickerSavedState) {
          context.pop();
        } else if (state is WidgetPickerError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      // A failed save keeps the choices on screen and only shows a message.
      buildWhen: (previous, current) =>
          !(previous is WidgetPickerSuccess && current is WidgetPickerError),
      builder: (context, state) {
        if (state is WidgetPickerSuccess) {
          return _PickerForm(state: state, qrOnly: qrOnly);
        }
        if (state is WidgetPickerError) {
          return Scaffold(body: AppErrorView(message: state.error));
        }
        return const Scaffold(body: AppLoadingIndicator());
      },
    );
  }
}

class _PickerForm extends StatelessWidget {
  const _PickerForm({required this.state, required this.qrOnly});

  final WidgetPickerSuccess state;
  final bool qrOnly;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<WidgetPickerBloc>();
    final colors = context.appColors;

    return AppFormScaffold(
      title: 'Choose what to show',
      fields: [
        Text(
          qrOnly
              ? 'Pick the QRs this widget steps through.'
              : 'Pick the entries this widget lists.',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colors.ink2),
        ),
        if (state.candidates.isEmpty)
          const AppEmptyState(
            icon: AppIcons.scan20,
            title: 'Nothing to show yet',
            message: 'Save a QR in QR Wallet first, then pick it here.',
          )
        else
          SettingsGroup(
            label: qrOnly ? 'QR codes' : 'Entries',
            rows: [
              for (final entry in state.candidates)
                SettingsRow(
                  leading: EntryTile(
                    emoji: entry.emoji,
                    name: entry.name,
                    color: entry.color,
                    size: EntryTileSize.compact,
                  ),
                  title: entry.name,
                  subtitle: entrySubtitle(entry),
                  onTap: () =>
                      bloc.add(WidgetPickerEvent.toggled(id: entry.id)),
                  trailing: AppSwitch(
                    value: state.selectedIds.contains(entry.id),
                    semanticLabel: 'Show ${entry.name}',
                    onChanged: (_) =>
                        bloc.add(WidgetPickerEvent.toggled(id: entry.id)),
                  ),
                ),
            ],
          ),
      ],
      actions: AppButton(
        label: 'Done',
        onPressed: state.canSave
            ? () => bloc.add(const WidgetPickerEvent.saved())
            : null,
      ),
    );
  }
}
