import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/trading_card.dart';

/// A saved QR shown as a card floating over a blurred, dimmed backdrop. Tapping
/// the backdrop closes it; long-pressing the card opens the entry actions.
class DisplayQrOverlay extends StatelessWidget {
  const DisplayQrOverlay({
    super.key,
    required this.entry,
    required this.onMore,
  });

  final EntryModel entry;
  final VoidCallback onMore;

  static const double _cardAspect =
      AppSizes.tradingCardHeight / AppSizes.tradingCardWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: Semantics(
              button: true,
              label: 'Close',
              excludeSemantics: true,
              onTap: () => context.pop(),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.pop(),
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: AppSizes.scrimBlur,
                      sigmaY: AppSizes.scrimBlur,
                    ),
                    child: ColoredBox(
                      color: colors.scrim.withValues(
                        alpha: AppColors.displayScrimOpacity,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final byWidth = math.min(
                    constraints.maxWidth - AppSpacing.l * 2,
                    AppSizes.tradingCardMaxWidth,
                  );
                  final byHeight =
                      (constraints.maxHeight -
                          AppSizes.overlayHintGap -
                          AppSizes.overlayHintHeight) /
                      _cardAspect;
                  final width = math.max(0.0, math.min(byWidth, byHeight));

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Absorbs taps so touching the card does not close it.
                      GestureDetector(
                        onTap: () {},
                        onLongPress: onMore,
                        child: SizedBox(
                          width: width,
                          height: width * _cardAspect,
                          child: FittedBox(child: TradingCard(entry: entry)),
                        ),
                      ),
                      const SizedBox(height: AppSizes.overlayHintGap),
                      ExcludeSemantics(
                        child: Text(
                          'TAP OUTSIDE TO CLOSE',
                          style: AppTypography.displayCaption.copyWith(
                            color: AppColors.cardHint,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
