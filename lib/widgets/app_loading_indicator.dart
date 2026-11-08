import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_colors.dart';

class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        label: 'Loading',
        child: CircularProgressIndicator(color: context.appColors.ink),
      ),
    );
  }
}
