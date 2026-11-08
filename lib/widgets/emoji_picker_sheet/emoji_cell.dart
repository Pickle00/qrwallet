import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_typography.dart';

class EmojiCell extends StatelessWidget {
  const EmojiCell({
    super.key,
    required this.char,
    required this.isSelected,
    required this.onTap,
  });

  final String char;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final radius = AppRadii.circular(AppRadii.md);

    return Semantics(
      button: true,
      selected: isSelected,
      label: char,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: isSelected
              ? BorderSide(
                  color: colors.ink,
                  width: AppSizes.selectedBorderWidth,
                )
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: AppSizes.emojiCell,
            child: Center(
              child: Text(
                char,
                style: AppTypography.emoji(AppSizes.emojiPicker),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
