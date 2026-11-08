import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_event.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_state.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// Pill button that imports a QR from the gallery instead of the camera.
class ScanGalleryButton extends StatelessWidget {
  const ScanGalleryButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<ScanBloc, bool>(
      (bloc) => bloc.state is ScanLoading,
    );

    return Material(
      color: AppColors.displayLine,
      borderRadius: AppRadii.circular(AppRadii.r24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isLoading
            ? null
            : () => context.read<ScanBloc>().add(
                const ScanEvent.galleryRequested(),
              ),
        child: Container(
          height: AppSizes.buttonHeightSm,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.v22),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(AppIcons.image18, color: AppColors.displayInk),
              const SizedBox(width: AppSpacing.s),
              Text(
                'Import from gallery',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: AppColors.displayInk),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
