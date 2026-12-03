import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_overlay.dart';
import 'package:qrwallet/screens/display_screen/widgets/trading_card.dart';

/// A saved QR shown as a colored trading card in the display overlay.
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
    return DisplayOverlay(
      onMore: onMore,
      builder: (context, available) {
        final byWidth = math.min(
          available.maxWidth,
          AppSizes.tradingCardMaxWidth,
        );
        final byHeight = available.maxHeight / _cardAspect;
        final width = math.max(0.0, math.min(byWidth, byHeight));

        return SizedBox(
          width: width,
          height: width * _cardAspect,
          child: FittedBox(child: TradingCard(entry: entry)),
        );
      },
    );
  }
}
