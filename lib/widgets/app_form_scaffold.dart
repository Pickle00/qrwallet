import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';
import 'package:qrwallet/widgets/app_screen_bar.dart';

/// Screen frame for the add and edit forms: back button and title on top, a
/// scrolling list of [fields], and [actions] pinned to the bottom.
class AppFormScaffold extends StatelessWidget {
  const AppFormScaffold({
    super.key,
    required this.title,
    required this.fields,
    required this.actions,
  });

  final String title;
  final List<Widget> fields;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AdaptiveBody(
          child: Column(
            children: [
              AppScreenBar(title: title),
              Expanded(
                // A plain scroll view, not a lazy list, so text fields keep
                // their text and focus while scrolled out of view.
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.gutter,
                    AppSpacing.v4,
                    AppSpacing.gutter,
                    AppSpacing.m,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < fields.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.v10),
                        fields[i],
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.gutter,
                  AppSpacing.s,
                  AppSpacing.gutter,
                  AppSpacing.v10,
                ),
                child: actions,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
