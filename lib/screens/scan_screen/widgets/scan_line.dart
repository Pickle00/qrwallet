import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_shadows.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';

/// Glowing line that sweeps up and down inside the viewfinder. It holds still
/// in the middle when the system asks to reduce animation.
class ScanLine extends StatefulWidget {
  const ScanLine({super.key});

  @override
  State<ScanLine> createState() => _ScanLineState();
}

class _ScanLineState extends State<ScanLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.scanSweep,
  );

  static const double _margin = AppSpacing.v18;
  static const double _travel =
      AppSizes.viewfinder - _margin * 2 - AppSizes.scanLineHeight;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Positioned must stay a direct descendant of the viewfinder's Stack, so
    // ExcludeSemantics goes inside it.
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final eased = AppMotion.standard.transform(_controller.value);
        return Positioned(
          left: _margin,
          top: _margin + _travel * eased,
          child: child!,
        );
      },
      child: ExcludeSemantics(
        child: Container(
          width: AppSizes.scanLineWidth,
          height: AppSizes.scanLineHeight,
          decoration: BoxDecoration(
            color: AppColors.scanLineGlow,
            borderRadius: AppRadii.circular(AppRadii.r2),
            boxShadow: AppShadows.scanLine,
          ),
        ),
      ),
    );
  }
}
