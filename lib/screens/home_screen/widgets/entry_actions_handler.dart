import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/entry_actions_sheet.dart';

/// Long-press handler for home entries: pin and delete go to the home BLoC.
Future<void> showHomeEntryActions(BuildContext context, EntryModel entry) {
  final bloc = context.read<HomeBloc>();
  return showEntryActions(
    context,
    entry: entry,
    onTogglePin: () => bloc.add(HomeEvent.entryPinToggled(entry: entry)),
    onDelete: () => bloc.add(HomeEvent.entryDeleted(id: entry.id)),
  );
}
