import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/theme/app_typography.dart';

/// A card floating over a dimmed backdrop, with a hint underneath. The
/// backdrop is not blurred: that is costly to draw on older phones.
/// Tapping the backdrop closes it; long-pressing the card calls [onMore].
/// Used by every kind of saved entry.
class DisplayOverlay extends StatelessWidget {
  const DisplayOverlay({
    super.key,
    required this.onMore,
    required this.builder,
  });

  final VoidCallback onMore;

  /// Builds the card for the room left on screen once the hint is counted.
  final Widget Function(BuildContext context, BoxConstraints available) builder;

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
                child: ColoredBox(
                  color: colors.scrim.withValues(
                    alpha: AppColors.displayScrimOpacity,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final available = BoxConstraints(
                    maxWidth: constraints.maxWidth - AppSpacing.l * 2,
                    maxHeight: math.max(
                      0,
                      constraints.maxHeight -
                          AppSizes.overlayHintGap -
                          AppSizes.overlayHintHeight,
                    ),
                  );

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Absorbs taps so touching the card does not close it.
                      GestureDetector(
                        onTap: () {},
                        onLongPress: onMore,
                        child: builder(context, available),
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
