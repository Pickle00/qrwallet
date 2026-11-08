import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';

/// Small all-caps heading above a group of controls or list items.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: Theme.of(
        context,
      ).textTheme.labelSmall?.copyWith(color: context.appColors.ink3),
    );
  }
}
