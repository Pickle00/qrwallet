import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/settings_row.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// A small-caps [label] over a rounded card of [rows] with dividers between.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.label, required this.rows});

  final String label;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(label),
        const SizedBox(height: AppSpacing.s),
        Material(
          color: colors.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadii.circular(AppRadii.r22),
            side: BorderSide(color: colors.line, width: AppSizes.borderWidth),
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0)
                  Padding(
                    padding: const EdgeInsets.only(
                      left: SettingsRow.dividerInset,
                    ),
                    child: Divider(
                      height: AppSizes.borderWidth,
                      thickness: AppSizes.borderWidth,
                      color: colors.line,
                    ),
                  ),
                rows[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}
