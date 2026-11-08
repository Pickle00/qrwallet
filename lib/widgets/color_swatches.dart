import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_color.dart';

/// Row of round color choices for an entry's accent.
class ColorSwatches extends StatelessWidget {
  const ColorSwatches({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final EntryColor selected;
  final ValueChanged<EntryColor> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final color in EntryColor.values)
          Expanded(
            child: _Swatch(
              color: color,
              isSelected: color == selected,
              onTap: () => onSelected(color),
            ),
          ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final EntryColor color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${colorLabel(color)} color',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.minTapTarget,
          child: Center(
            child: Container(
              width: AppSizes.swatch,
              height: AppSizes.swatch,
              padding: const EdgeInsets.all(AppSpacing.v3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? colors.ink : Colors.transparent,
                  width: AppSizes.selectedBorderWidth,
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.tint(color).solid,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
