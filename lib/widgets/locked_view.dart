import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_icon.dart';

/// Full-screen "locked" page: a lock badge, a message and an unlock button.
class LockedView extends StatelessWidget {
  const LockedView({
    super.key,
    required this.title,
    required this.message,
    required this.onUnlock,
  });

  final String title;
  final String message;
  final VoidCallback onUnlock;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: AdaptiveBody(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.v36),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppSizes.lockBadge,
                    height: AppSizes.lockBadge,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      shape: BoxShape.circle,
                    ),
                    child: const ExcludeSemantics(
                      child: AppIcon(AppIcons.lock40),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.v20),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(color: colors.ink2),
                  ),
                  const SizedBox(height: AppSpacing.v20),
                  SizedBox(
                    width: AppSizes.unlockButtonWidth,
                    child: AppButton(
                      label: 'Unlock with biometrics',
                      icon: AppIcons.lock18,
                      onPressed: onUnlock,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
