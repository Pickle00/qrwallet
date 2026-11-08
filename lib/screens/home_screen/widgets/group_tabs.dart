import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/widgets/app_segmented_control.dart';

/// All / Pay / Social / Other segmented control.
class GroupTabs extends StatelessWidget {
  const GroupTabs({super.key, required this.selected});

  /// Null while the "All" tab is selected.
  final EntryGroup? selected;

  static const List<EntryGroup?> _filters = [null, ...EntryGroup.values];

  @override
  Widget build(BuildContext context) {
    return AppSegmentedControl<EntryGroup?>(
      values: _filters,
      selected: selected,
      labelOf: groupFilterLabel,
      onSelected: (group) =>
          context.read<HomeBloc>().add(HomeEvent.groupSelected(group: group)),
    );
  }
}
