import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/home_bloc/home_state.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/screens/add_method_sheet/add_method_sheet.dart';
import 'package:qrwallet/screens/home_screen/widgets/entry_actions_handler.dart';
import 'package:qrwallet/screens/home_screen/widgets/entry_row.dart';
import 'package:qrwallet/widgets/app_empty_state.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// The list under the pinned grid: a heading, the entry rows, and a hint or
/// empty state when there is nothing more to show. A sliver.
class EntriesSection extends StatelessWidget {
  const EntriesSection({super.key, required this.state, required this.isQuery});

  final HomeSuccess state;

  /// True while search text is entered, so the list shows matches from every
  /// tab instead of the selected one.
  final bool isQuery;

  @override
  Widget build(BuildContext context) {
    final listed = state.listed;

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.m,
        AppSpacing.gutter,
        AppSpacing.fabClearance,
      ),
      sliver: SliverMainAxisGroup(
        slivers: [
          if (listed.isNotEmpty) ...[
            SliverToBoxAdapter(child: SectionLabel(_heading())),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.v10)),
            SliverList.separated(
              itemCount: listed.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppSpacing.s),
              itemBuilder: (context, index) => EntryRow(
                entry: listed[index],
                onTap: () =>
                    context.push(AppRoutes.entryPath(listed[index].id)),
                onLongPress: () => showHomeEntryActions(context, listed[index]),
              ),
            ),
          ],
          SliverToBoxAdapter(child: _footer(context)),
        ],
      ),
    );
  }

  String _heading() {
    if (isQuery) {
      return state.total == 1 ? '1 result' : '${state.total} results';
    }
    final group = state.group;
    return group == null
        ? 'All entries · ${state.total}'
        : 'All ${groupLabel(group)} · ${state.total}';
  }

  Widget _footer(BuildContext context) {
    if (isQuery) {
      return state.total > 0
          ? const SizedBox.shrink()
          : const AppEmptyState(
              icon: AppIcons.search20,
              title: 'No matches',
              message: 'Nothing saved under that name.',
            );
    }
    if (state.group == EntryGroup.social) {
      return Padding(
        padding: EdgeInsets.only(top: state.listed.isEmpty ? 0 : AppSpacing.s),
        child: AppEmptyState(
          icon: AppIcons.link20,
          title: 'Paste or share a link',
          message:
              'Instagram, TikTok, WhatsApp, LinkedIn. We draw a clean QR for you.',
          onTap: () => context.push(AppRoutes.pasteLink),
        ),
      );
    }
    if (state.total == 0) {
      return AppEmptyState(
        icon: AppIcons.scan20,
        title: 'Nothing here yet',
        message: state.group == null
            ? 'Tap Add to save your first code.'
            : 'Tap Add to save your first ${groupLabel(state.group!)} code.',
        onTap: () => showAddMethodSheet(context),
      );
    }
    return const SizedBox.shrink();
  }
}
