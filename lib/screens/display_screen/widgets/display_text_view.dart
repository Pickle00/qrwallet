import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_event.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_dialog_card.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_overlay.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';
import 'package:qrwallet/widgets/qr_box.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// Saved text details in the display overlay: the text, a small QR, copy and
/// share.
class DisplayTextView extends StatelessWidget {
  const DisplayTextView({super.key, required this.entry, required this.onMore});

  final EntryModel entry;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DisplayBloc>();

    return DisplayOverlay(
      onMore: onMore,
      builder: (context, available) => DisplayDialogCard(
        entry: entry,
        available: available,
        onMore: onMore,
        contentSpacing: AppSpacing.v14,
        buildContent: (context, innerWidth) => [
          _DetailsCard(
            details: entry.payload,
            onCopy: () => bloc.add(const DisplayEvent.copyRequested()),
          ),
          QrBox(
            data: entry.payload,
            boxSize: AppSizes.qrTextCard,
            codeSize: AppSizes.qrTextCode,
            radius: AppRadii.r26,
            semanticLabel: 'QR code for ${entry.name}',
          ),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: 'Copy',
                  icon: AppIcons.copy18,
                  onPressed: () => bloc.add(const DisplayEvent.copyRequested()),
                ),
              ),
              const SizedBox(width: AppSpacing.v10),
              Expanded(
                child: AppButton(
                  label: 'Share',
                  icon: AppIcons.share18,
                  variant: AppButtonVariant.secondary,
                  onPressed: () =>
                      bloc.add(const DisplayEvent.shareRequested()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.details, required this.onCopy});

  final String details;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.v18),
      decoration: BoxDecoration(
        color: colors.bg,
        borderRadius: AppRadii.circular(AppRadii.r24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SectionLabel('Details'),
              AppIconButton(
                icon: AppIcons.copy16,
                tooltip: 'Copy details',
                diameter: AppSizes.iconButtonSm,
                background: colors.surface,
                onPressed: onCopy,
              ),
            ],
          ),
          Text(details, style: AppTypography.monoL.copyWith(color: colors.ink)),
        ],
      ),
    );
  }
}
