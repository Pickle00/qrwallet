import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// Shows how the typed details will look once saved. Decorative: the real copy
/// button lives on the full-screen view.
class DetailsPreviewCard extends StatelessWidget {
  const DetailsPreviewCard({
    super.key,
    required this.name,
    required this.details,
  });

  final String name;
  final String details;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.v18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r24),
        border: Border.all(color: colors.line, width: AppSizes.borderWidth),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Preview'),
          const SizedBox(height: AppSpacing.v12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.v2),
                    Text(
                      details,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.monoM.copyWith(color: colors.ink2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.v10),
              ExcludeSemantics(
                child: Container(
                  width: AppSizes.tile,
                  height: AppSizes.tile,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: AppIcon(AppIcons.copy18, color: scheme.onPrimary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
