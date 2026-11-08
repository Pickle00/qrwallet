import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';

/// Top bar of a pushed screen: a back button and the screen title.
class AppScreenBar extends StatelessWidget {
  const AppScreenBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.appBarHeight,
      child: Row(
        children: [
          const SizedBox(width: AppSpacing.v4),
          AppIconButton(
            icon: AppIcons.back22,
            tooltip: 'Back',
            diameter: AppSizes.iconButtonLg,
            onPressed: () => context.pop(),
          ),
          const SizedBox(width: AppSpacing.v4),
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
        ],
      ),
    );
  }
}
