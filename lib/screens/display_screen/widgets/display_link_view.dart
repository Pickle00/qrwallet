import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_event.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_page.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/qr_box.dart';

/// Full-screen view of a saved link: big QR, the link, copy and share.
class DisplayLinkView extends StatelessWidget {
  const DisplayLinkView({super.key, required this.entry, required this.onMore});

  final EntryModel entry;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DisplayBloc>();

    return DisplayPage(
      entry: entry,
      onMore: onMore,
      contentSpacing: AppSpacing.v18,
      buildContent: (context, width) => [
        QrBox(
          data: entry.payload,
          boxSize: width,
          codeSize: width - AppSpacing.xl - AppSpacing.v8,
          radius: AppRadii.r32,
          semanticLabel: 'QR code for ${entry.name}',
        ),
        _LinkRow(link: entry.payload),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Copy link',
                icon: AppIcons.copy18,
                variant: AppButtonVariant.surface,
                onPressed: () => bloc.add(const DisplayEvent.copyRequested()),
              ),
            ),
            const SizedBox(width: AppSpacing.v10),
            Expanded(
              child: AppButton(
                label: 'Share',
                icon: AppIcons.share18,
                onPressed: () => bloc.add(const DisplayEvent.shareRequested()),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.v14,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.circular(AppRadii.r18),
      ),
      child: Row(
        children: [
          ExcludeSemantics(child: AppIcon(AppIcons.link16, color: colors.ink2)),
          const SizedBox(width: AppSpacing.v10),
          Expanded(
            child: Text(
              displayLink(link),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.monoM.copyWith(color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
