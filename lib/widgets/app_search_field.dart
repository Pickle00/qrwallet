import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';

/// Rounded search box with a leading magnifier and a clear button.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onChanged,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      child: Builder(
        builder: (context) {
          final focused = Focus.of(context).hasFocus;
          return AnimatedContainer(
            duration: AppMotion.short,
            height: AppSizes.searchHeight,
            padding: const EdgeInsets.only(left: AppSpacing.m),
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: AppRadii.circular(AppRadii.r24),
              border: Border.all(
                color: focused ? colors.ink : Colors.transparent,
                width: AppSizes.selectedBorderWidth,
              ),
            ),
            child: Row(
              children: [
                AppIcon(AppIcons.search20, color: colors.ink2),
                const SizedBox(width: AppSpacing.v10),
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: onChanged,
                    autofocus: autofocus,
                    textInputAction: TextInputAction.search,
                    cursorColor: colors.ink,
                    style: textTheme.bodyLarge,
                    decoration: InputDecoration.collapsed(
                      hintText: hintText,
                      hintStyle: textTheme.bodyLarge?.copyWith(
                        color: colors.ink2,
                      ),
                    ),
                  ),
                ),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, _) {
                    if (value.text.isEmpty) {
                      return const SizedBox(width: AppSpacing.m);
                    }
                    return AppIconButton(
                      icon: AppIcons.x18,
                      tooltip: 'Clear search',
                      iconColor: colors.ink2,
                      onPressed: () {
                        controller.clear();
                        onChanged('');
                      },
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
