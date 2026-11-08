import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qrwallet/core/theme/app_icons.dart';

/// A bundled SVG icon drawn at its design size and tinted with one color.
class AppIcon extends StatelessWidget {
  const AppIcon(this.icon, {super.key, this.color, this.semanticLabel});

  final AppIcons icon;
  final Color? color;

  /// Set for icons that carry meaning on their own. Decorative icons next to a
  /// text label leave it null and are hidden from screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tint =
        color ??
        IconTheme.of(context).color ??
        Theme.of(context).colorScheme.onSurface;
    return SvgPicture.asset(
      icon.assetPath,
      width: icon.size,
      height: icon.size,
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}
