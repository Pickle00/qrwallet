import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_event.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/widgets/color_swatches.dart';
import 'package:qrwallet/widgets/emoji_picker_sheet/emoji_picker_sheet.dart';
import 'package:qrwallet/widgets/entry_icon_row.dart';
import 'package:qrwallet/widgets/group_chips.dart';
import 'package:qrwallet/widgets/section_label.dart';

/// The icon, color and group choices shared by every add and edit form.
class EntryFormStyleSection extends StatelessWidget {
  const EntryFormStyleSection({super.key, required this.draft});

  final EntryDraftModel draft;

  Future<void> _pickEmoji(BuildContext context) async {
    final bloc = context.read<EntryFormBloc>();
    final pick = await showEmojiPickerSheet(context, current: draft.emoji);
    if (pick != null) bloc.add(EntryFormEvent.emojiChanged(emoji: pick.emoji));
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EntryFormBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EntryIconRow(
          emoji: draft.emoji,
          name: draft.name,
          color: draft.color,
          onChange: () => _pickEmoji(context),
        ),
        const SizedBox(height: AppSpacing.v10),
        const SectionLabel('Color'),
        const SizedBox(height: AppSpacing.s),
        ColorSwatches(
          selected: draft.color,
          onSelected: (color) =>
              bloc.add(EntryFormEvent.colorChanged(color: color)),
        ),
        const SizedBox(height: AppSpacing.v10),
        const SectionLabel('Group'),
        const SizedBox(height: AppSpacing.s),
        GroupChips(
          selected: draft.group,
          onSelected: (group) =>
              bloc.add(EntryFormEvent.groupChanged(group: group)),
        ),
      ],
    );
  }
}
