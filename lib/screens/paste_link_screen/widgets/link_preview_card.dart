import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/widgets/qr_box.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// Small QR drawn from the pasted link, next to the link itself.
class LinkPreviewCard extends StatelessWidget {
  const LinkPreviewCard({super.key, required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.v14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r24),
        border: Border.all(color: colors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          QrBox(
            data: link,
            boxSize: AppSizes.qrPasteBox,
            codeSize: AppSizes.qrPasteCode,
            radius: AppRadii.lg,
            semanticLabel: 'QR code preview',
          ),
          const SizedBox(width: AppSpacing.v14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionLabel('Preview'),
                const SizedBox(height: AppSpacing.v4),
                Text(
                  displayLink(link),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.monoM.copyWith(color: colors.ink),
                ),
                const SizedBox(height: AppSpacing.v4),
                Text(
                  'Drawn fresh from the link, sharp at any size.',
                  style: textTheme.bodyMedium?.copyWith(color: colors.ink2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
