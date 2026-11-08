import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/settings_display_utils.dart';
import 'package:qrwallet/models/app_theme_mode.dart';
import 'package:qrwallet/widgets/app_segmented_control.dart';

/// Settings row for the light, dark or system theme choice.
class ThemeModeRow extends StatelessWidget {
  const ThemeModeRow({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AppThemeMode selected;
  final ValueChanged<AppThemeMode> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.v14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Theme', style: textTheme.titleMedium),
          Text(
            'System follows your phone\'s light or dark mode',
            style: textTheme.bodyMedium?.copyWith(color: colors.ink2),
          ),
          const SizedBox(height: AppSpacing.v12),
          AppSegmentedControl<AppThemeMode>(
            values: AppThemeMode.values,
            selected: selected,
            labelOf: themeModeLabel,
            onSelected: onSelected,
          ),
        ],
      ),
    );
  }
}
