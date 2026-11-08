import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_group.dart';

/// All / Pay / Social / Other segmented control.
class GroupTabs extends StatelessWidget {
  const GroupTabs({super.key, required this.selected});

  /// Null while the "All" tab is selected.
  final EntryGroup? selected;

  static const List<EntryGroup?> _filters = [null, ...EntryGroup.values];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.v4),
      decoration: BoxDecoration(
        color: context.appColors.surface2,
        borderRadius: AppRadii.circular(AppRadii.r24),
      ),
      child: Row(
        children: [
          for (final group in _filters) ...[
            if (group != _filters.first) const SizedBox(width: AppSpacing.v2),
            Expanded(
              child: _GroupTab(
                label: groupFilterLabel(group),
                isSelected: group == selected,
                onTap: () => context.read<HomeBloc>().add(
                  HomeEvent.groupSelected(group: group),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _GroupTab extends StatelessWidget {
  const _GroupTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.minTapTarget,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.v4),
            child: AnimatedContainer(
              duration: AppMotion.short,
              decoration: BoxDecoration(
                color: isSelected ? scheme.primary : Colors.transparent,
                borderRadius: AppRadii.circular(AppRadii.r20),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isSelected ? scheme.onPrimary : context.appColors.ink2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
