import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_group.dart';

/// Pay / Social / Other choice chips.
class GroupChips extends StatelessWidget {
  const GroupChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final EntryGroup selected;
  final ValueChanged<EntryGroup> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s,
      children: [
        for (final group in EntryGroup.values)
          _GroupChip(
            label: groupLabel(group),
            isSelected: group == selected,
            onTap: () => onSelected(group),
          ),
      ],
    );
  }
}

class _GroupChip extends StatelessWidget {
  const _GroupChip({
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
    final colors = context.appColors;
    final radius = AppRadii.circular(AppRadii.r20);

    return Semantics(
      button: true,
      selected: isSelected,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.minTapTarget,
          child: Center(
            child: Material(
              color: isSelected ? scheme.primary : colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: isSelected
                    ? BorderSide.none
                    : BorderSide(
                        color: colors.line,
                        width: AppSizes.borderWidth,
                      ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: Container(
                  height: AppSizes.chipHeight,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.v18,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: isSelected ? scheme.onPrimary : colors.ink2,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
