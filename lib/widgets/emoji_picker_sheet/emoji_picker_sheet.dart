import 'package:flutter/material.dart';
import 'package:qrwallet/core/data/emoji_catalog.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/emoji_search_utils.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_icon_button.dart';
import 'package:qrwallet/widgets/app_search_field.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_category_tabs.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_grid.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_search_results.dart';
import 'package:qrwallet/widgets/sheet_handle.dart';

/// What the picker returns. A null [emoji] means "show initials instead".
typedef EmojiPick = ({String? emoji});

/// Opens the emoji picker. The result is null when the sheet is dismissed.
Future<EmojiPick?> showEmojiPickerSheet(
  BuildContext context, {
  required String? current,
}) {
  return showModalBottomSheet<EmojiPick>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => EmojiPickerSheet(current: current),
  );
}

class EmojiPickerSheet extends StatefulWidget {
  const EmojiPickerSheet({super.key, required this.current});

  final String? current;

  @override
  State<EmojiPickerSheet> createState() => _EmojiPickerSheetState();
}

class _EmojiPickerSheetState extends State<EmojiPickerSheet> {
  final TextEditingController _search = TextEditingController();
  final Map<int, GlobalKey> _rowKeys = {};
  late String? _selected = widget.current;
  String _tab = emojiCategoryTabs.first;
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _select(String char) {
    FocusScope.of(context).unfocus();
    setState(() => _selected = char);
  }

  void _jumpTo(String char) {
    setState(() => _tab = char);
    final row = emojiRowIndex(char, columns: AppSizes.emojiColumns);
    final target = row == null ? null : _rowKeys[row]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: AppMotion.medium,
      curve: AppMotion.standard,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final isSearching = _query.trim().isNotEmpty;

    return AnimatedPadding(
      duration: AppMotion.short,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: FractionallySizedBox(
        heightFactor: AppSizes.emojiSheetHeightFactor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.v10),
              const Center(child: SheetHandle()),
              const SizedBox(height: AppSpacing.v14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Choose an emoji', style: textTheme.titleLarge),
                        Text(
                          'Pick any emoji · works offline',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.ink2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppIconButton(
                    icon: AppIcons.x20,
                    tooltip: 'Close',
                    background: colors.surface,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.v14),
              AppSearchField(
                controller: _search,
                hintText: 'Search emoji (bank, cash, shop…)',
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: AppSpacing.v14),
              if (!isSearching) ...[
                EmojiCategoryTabs(selected: _tab, onSelected: _jumpTo),
                const SizedBox(height: AppSpacing.v14),
              ],
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: isSearching
                      ? EmojiSearchResults(
                          results: searchEmojis(_query),
                          selected: _selected,
                          onSelected: _select,
                        )
                      : EmojiGrid(
                          rowKeys: _rowKeys,
                          selected: _selected,
                          onSelected: _select,
                        ),
                ),
              ),
              if (keyboardHeight == 0)
                _Footer(
                  onInitials: () =>
                      Navigator.of(context).pop<EmojiPick>((emoji: null)),
                  onDone: () =>
                      Navigator.of(context).pop<EmojiPick>((emoji: _selected)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.onInitials, required this.onDone});

  final VoidCallback onInitials;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: context.appColors.line,
            width: AppSizes.borderWidth,
          ),
        ),
      ),
      padding: const EdgeInsets.only(
        top: AppSpacing.v12,
        bottom: AppSpacing.v10,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            SizedBox(
              width: AppSizes.secondaryButtonWidth,
              child: AppButton(
                label: 'Use initials',
                variant: AppButtonVariant.secondary,
                onPressed: onInitials,
              ),
            ),
            const SizedBox(width: AppSpacing.v10),
            Expanded(
              child: AppButton(label: 'Done', onPressed: onDone),
            ),
          ],
        ),
      ),
    );
  }
}
