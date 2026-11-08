import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';

/// Pill-shaped control where exactly one of [values] is selected. Each option
/// shares the width equally.
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  final List<T> values;
  final T selected;
  final String Function(T value) labelOf;
  final ValueChanged<T> onSelected;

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
          for (var i = 0; i < values.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.v2),
            Expanded(
              child: _Segment(
                label: labelOf(values[i]),
                isSelected: values[i] == selected,
                onTap: () => onSelected(values[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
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
