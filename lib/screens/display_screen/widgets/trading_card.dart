import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_shadows.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/core/utils/entry_display_utils.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/entry_tile.dart';
import 'package:qrwallet/widgets/qr_code_view.dart';

/// The entry as a colored card with a big QR. Laid out at its design size of
/// 312 × 472; wrap it in a `FittedBox` to scale it.
class TradingCard extends StatelessWidget {
  const TradingCard({super.key, required this.entry});

  final EntryModel entry;

  @override
  Widget build(BuildContext context) {
    final lines = watermarkLines(entry.name);

    return SizedBox(
      width: AppSizes.tradingCardWidth,
      height: AppSizes.tradingCardHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.displayCardColor(entry.color),
          borderRadius: AppRadii.circular(AppRadii.r28),
          border: Border.all(
            color: AppColors.cardBorder,
            width: AppSizes.selectedBorderWidth,
          ),
          boxShadow: AppShadows.tradingCard,
        ),
        child: ClipRRect(
          borderRadius: AppRadii.circular(AppRadii.r26),
          child: Stack(
            children: [
              if (lines.length == 2) ...[
                _Watermark(
                  text: lines.first,
                  top: AppSizes.watermarkFirstTop,
                  opacity: AppColors.watermarkFirstOpacity,
                ),
                _Watermark(
                  text: lines.last,
                  top: AppSizes.watermarkSecondTop,
                  opacity: AppColors.watermarkLastOpacity,
                ),
              ] else if (lines.length == 1)
                _Watermark(
                  text: lines.first,
                  top: AppSizes.watermarkSecondTop,
                  opacity: AppColors.watermarkLastOpacity,
                ),
              const Positioned.fill(child: _Sheen()),
              Positioned(
                left: AppSizes.tradingCardInset,
                top: AppSpacing.m,
                child: EntryTile(
                  emoji: entry.emoji,
                  name: entry.name,
                  color: entry.color,
                  size: EntryTileSize.card,
                  background: AppColors.displayTileColor(entry.color),
                  foreground: AppColors.displayBg,
                ),
              ),
              Positioned(
                left: AppSizes.tradingCardTextLeft,
                right: AppSizes.tradingCardInset,
                top: AppSpacing.m,
                child: Text(
                  entry.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.cardTitle.copyWith(
                    color: AppColors.qrCard,
                  ),
                ),
              ),
              Positioned(
                left: AppSizes.tradingCardTextLeft,
                right: AppSizes.tradingCardInset,
                top: AppSizes.tradingCardCaptionTop,
                child: Text(
                  entryCaption(entry),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.displayCaption.copyWith(
                    color: AppColors.cardCaption,
                  ),
                ),
              ),
              Positioned(
                left: AppSizes.tradingCardInset,
                top: AppSizes.tradingCardPlateTop,
                child: Container(
                  width: AppSizes.tradingCardPlate,
                  height: AppSizes.tradingCardPlate,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.qrCard,
                    borderRadius: AppRadii.circular(AppRadii.r20),
                  ),
                  child: QrCodeView(
                    data: entry.payload,
                    size: AppSizes.tradingCardCode,
                    semanticLabel: 'QR code for ${entry.name}',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Watermark extends StatelessWidget {
  const _Watermark({
    required this.text,
    required this.top,
    required this.opacity,
  });

  final String text;
  final double top;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: AppSizes.watermarkLeft,
      top: top,
      width: AppSizes.tradingCardWidth - AppSizes.watermarkLeft * 2,
      child: ExcludeSemantics(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            style: AppTypography.displayWatermark.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = AppSizes.watermarkStroke
                ..color = AppColors.qrCard.withValues(alpha: opacity),
            ),
          ),
        ),
      ),
    );
  }
}

class _Sheen extends StatelessWidget {
  const _Sheen();

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AppColors.cardSheenBegin,
            end: AppColors.cardSheenEnd,
            colors: [
              AppColors.cardSheenLight,
              AppColors.cardSheenClear,
              AppColors.cardSheenDark,
            ],
            stops: AppColors.cardSheenStops,
          ),
        ),
      ),
    );
  }
}
