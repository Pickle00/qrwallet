import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// Reassurance line at the bottom of Settings.
class PrivacyNote extends StatelessWidget {
  const PrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.v14,
        vertical: AppSpacing.v12,
      ),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: AppRadii.circular(AppRadii.lg),
      ),
      child: Row(
        children: [
          const ExcludeSemantics(child: AppIcon(AppIcons.shield18)),
          const SizedBox(width: AppSpacing.v10),
          Expanded(
            child: Text(
              'Everything stays on this device. No account, no cloud.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
