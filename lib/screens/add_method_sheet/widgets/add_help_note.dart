import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// Blue note warning that codes which refresh cannot be saved.
class AddHelpNote extends StatelessWidget {
  const AddHelpNote({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tint = colors.tint(EntryColor.blue);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.v14,
        vertical: AppSpacing.v12,
      ),
      decoration: BoxDecoration(
        color: tint.wash,
        borderRadius: AppRadii.circular(AppRadii.lg),
      ),
      child: Row(
        children: [
          AppIcon(AppIcons.info16, color: tint.solid),
          const SizedBox(width: AppSpacing.v10),
          Expanded(
            child: Text(
              'Codes that refresh every minute, like Alipay or WeChat pay '
              'codes, cannot be saved.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
