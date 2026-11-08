import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';

/// App wordmark on the left, search toggle on the right.
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key, required this.searching});

  final bool searching;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: AppSizes.logoTile,
              height: AppSizes.logoTile,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.displayBg,
                borderRadius: AppRadii.circular(AppRadii.r10),
              ),
              child: const ExcludeSemantics(
                child: AppIcon(AppIcons.scan18, color: AppColors.displayInk),
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Text('QR Wallet', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        Row(
          children: [
            AppIconButton(
              icon: searching ? AppIcons.x20 : AppIcons.search20,
              tooltip: searching ? 'Close search' : 'Search',
              background: colors.surface,
              borderColor: colors.line,
              onPressed: () =>
                  context.read<HomeBloc>().add(const HomeEvent.searchToggled()),
            ),
            AppIconButton(
              icon: AppIcons.sliders20,
              tooltip: 'Settings',
              background: colors.surface,
              borderColor: colors.line,
              onPressed: () => context.push(AppRoutes.settings),
            ),
          ],
        ),
      ],
    );
  }
}
