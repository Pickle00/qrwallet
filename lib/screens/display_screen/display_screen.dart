import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/display_bloc/display_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_event.dart';
import 'package:qrwallet/blocs/display_bloc/display_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_link_view.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_qr_overlay.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_text_view.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/entry_actions_sheet.dart';
import 'package:qrwallet/widgets/locked_view.dart';

/// Shows one saved entry at max brightness, as a card floating over the
/// previous screen. QR entries get a colored trading card; links and text get
/// a dialog card with their details.
class DisplayScreen extends StatelessWidget {
  const DisplayScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DisplayBloc>()..add(DisplayEvent.started(id: id)),
      child: const _DisplayView(),
    );
  }
}

class _DisplayView extends StatelessWidget {
  const _DisplayView();

  void _onState(BuildContext context, DisplayState state) {
    if (state is DisplayDeleted) {
      context.pop();
    } else if (state is DisplaySuccess &&
        state.notice == DisplayNotice.copied) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Copied')));
    } else if (state is DisplayError) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(state.error)));
    }
  }

  void _openActions(BuildContext context, EntryModel entry) {
    final bloc = context.read<DisplayBloc>();
    showEntryActions(
      context,
      entry: entry,
      onTogglePin: () => bloc.add(const DisplayEvent.pinToggled()),
      onDelete: () => bloc.add(const DisplayEvent.deleteRequested()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DisplayBloc, DisplayState>(
      listener: _onState,
      // A failed action keeps the entry on screen and only shows a message.
      buildWhen: (previous, current) =>
          !(previous is DisplaySuccess && current is DisplayError),
      builder: (context, state) {
        if (state is DisplaySuccess) {
          final entry = state.entry;
          void onMore() => _openActions(context, entry);
          return switch (entry.kind) {
            EntryKind.qr => DisplayQrOverlay(entry: entry, onMore: onMore),
            EntryKind.link => DisplayLinkView(entry: entry, onMore: onMore),
            EntryKind.text => DisplayTextView(entry: entry, onMore: onMore),
          };
        }
        if (state is DisplayLocked) {
          return LockedView(
            title: 'Unlock to show',
            message:
                '${state.entry.name} is protected. A payment QR identifies your account, so we ask first.',
            onUnlock: () => context.read<DisplayBloc>().add(
              const DisplayEvent.unlockRequested(),
            ),
          );
        }
        if (state is DisplayError) {
          return Scaffold(body: AppErrorView(message: state.error));
        }
        return const Scaffold(body: AppLoadingIndicator());
      },
    );
  }
}
