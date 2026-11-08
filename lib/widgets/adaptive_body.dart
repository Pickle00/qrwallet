import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_breakpoints.dart';

/// Keeps a single-column screen readable on wide windows by centering it and
/// capping its width.
class AdaptiveBody extends StatelessWidget {
  const AdaptiveBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.contentMaxWidth,
        ),
        child: child,
      ),
    );
  }
}
