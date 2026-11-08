import 'package:flutter/material.dart';
import 'package:qrwallet/blocs/home_bloc/home_state.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/screens/home_screen/widgets/entries_section.dart';
import 'package:qrwallet/screens/home_screen/widgets/group_tabs.dart';
import 'package:qrwallet/screens/home_screen/widgets/home_search_bar.dart';
import 'package:qrwallet/screens/home_screen/widgets/home_top_bar.dart';
import 'package:qrwallet/screens/home_screen/widgets/pinned_section.dart';

/// Scrolling body of the home screen for a loaded list of entries.
class HomeContent extends StatelessWidget {
  const HomeContent({super.key, required this.state});

  final HomeSuccess state;

  @override
  Widget build(BuildContext context) {
    final isQuery = state.searching && state.query.trim().isNotEmpty;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            AppSpacing.s,
            AppSpacing.gutter,
            0,
          ),
          sliver: SliverList.list(
            children: [
              HomeTopBar(searching: state.searching),
              const SizedBox(height: AppSpacing.m),
              Text('My QRs', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: AppSpacing.m),
              if (state.searching)
                const HomeSearchBar()
              else
                GroupTabs(selected: state.group),
            ],
          ),
        ),
        if (state.pinned.isNotEmpty) PinnedSection(entries: state.pinned),
        EntriesSection(state: state, isQuery: isQuery),
      ],
    );
  }
}
