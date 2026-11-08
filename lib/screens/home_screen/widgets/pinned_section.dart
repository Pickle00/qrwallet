import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/home_screen/widgets/entry_actions_handler.dart';
import 'package:qrwallet/screens/home_screen/widgets/pinned_card.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// "Pinned" heading and two-column grid of pinned entries, as a sliver.
class PinnedSection extends StatelessWidget {
  const PinnedSection({super.key, required this.entries});

  final List<EntryModel> entries;

  static const int _columns = 2;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.m,
        AppSpacing.gutter,
        0,
      ),
      sliver: SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Row(
              children: [
                AppIcon(AppIcons.pin12, color: context.appColors.ink3),
                const SizedBox(width: AppSpacing.v6),
                const SectionLabel('Pinned'),
              ],
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.v10)),
          SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _columns,
              mainAxisSpacing: AppSpacing.v12,
              crossAxisSpacing: AppSpacing.v12,
              mainAxisExtent: AppSizes.pinnedCardHeight,
            ),
            delegate: SliverChildBuilderDelegate(
              childCount: entries.length,
              (context, index) => PinnedCard(
                entry: entries[index],
                onTap: () =>
                    context.push(AppRoutes.entryPath(entries[index].id)),
                onLongPress: () =>
                    showHomeEntryActions(context, entries[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
