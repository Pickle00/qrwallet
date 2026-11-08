import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_title_block.dart';
import 'package:qrwallet/screens/display_screen/widgets/display_top_bar.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';

/// Full-screen page used by link and text entries: top bar, the entry's title,
/// and [buildContent] centered below it. The content scrolls when the screen is
/// too short to fit it.
class DisplayPage extends StatelessWidget {
  const DisplayPage({
    super.key,
    required this.entry,
    required this.onMore,
    required this.contentSpacing,
    required this.buildContent,
  });

  final EntryModel entry;
  final VoidCallback onMore;
  final double contentSpacing;

  /// Builds the content under the title for a column [width] wide.
  final List<Widget> Function(BuildContext context, double width) buildContent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AdaptiveBody(
          child: Column(
            children: [
              DisplayTopBar(onMore: onMore),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = (constraints.maxWidth - AppSpacing.gutter * 2)
                        .clamp(0.0, AppSizes.displayContentWidth);
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: SizedBox(
                            width: width,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DisplayTitleBlock(entry: entry),
                                SizedBox(height: contentSpacing),
                                for (final child in buildContent(
                                  context,
                                  width,
                                )) ...[child, SizedBox(height: contentSpacing)],
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
