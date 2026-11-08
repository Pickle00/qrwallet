import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/confirm_dialog.dart';
import 'package:qrwallet/widgets/sheet_handle.dart';

enum EntryAction { edit, togglePin, delete }

/// Lets the user pick what to do with [entry]. Null when dismissed.
Future<EntryAction?> showEntryActionsSheet(
  BuildContext context, {
  required EntryModel entry,
}) {
  return showModalBottomSheet<EntryAction>(
    context: context,
    useSafeArea: true,
    builder: (context) => _EntryActionsSheet(entry: entry),
  );
}

/// Opens the actions sheet for [entry] and carries out the chosen action:
/// editing opens the edit screen, pinning and deleting call back to the
/// caller's BLoC. Deleting asks for confirmation first.
Future<void> showEntryActions(
  BuildContext context, {
  required EntryModel entry,
  required VoidCallback onTogglePin,
  required VoidCallback onDelete,
}) async {
  final router = GoRouter.of(context);

  final action = await showEntryActionsSheet(context, entry: entry);
  if (action == null || !context.mounted) return;

  switch (action) {
    case EntryAction.edit:
      router.push(AppRoutes.edit, extra: entry);
    case EntryAction.togglePin:
      onTogglePin();
    case EntryAction.delete:
      if (await confirmDeleteEntry(context, entry.name)) onDelete();
  }
}

/// Asks before deleting. True only when the user confirms.
Future<bool> confirmDeleteEntry(BuildContext context, String name) {
  return confirmDestructive(
    context,
    title: 'Delete $name?',
    message: 'It is removed from this device. This cannot be undone.',
    confirmLabel: 'Delete',
  );
}

class _EntryActionsSheet extends StatelessWidget {
  const _EntryActionsSheet({required this.entry});

  final EntryModel entry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.v10,
        AppSpacing.gutter,
        AppSpacing.m,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: SheetHandle()),
          const SizedBox(height: AppSpacing.m),
          Text(
            entry.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.s),
          _ActionRow(label: 'Edit', action: EntryAction.edit),
          _ActionRow(
            label: entry.pinned ? 'Unpin' : 'Pin to top',
            action: EntryAction.togglePin,
          ),
          _ActionRow(
            label: 'Delete',
            action: EntryAction.delete,
            color: colors.danger,
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.label, required this.action, this.color});

  final String label;
  final EntryAction action;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).pop(action),
      child: SizedBox(
        height: AppSizes.actionRowHeight,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
