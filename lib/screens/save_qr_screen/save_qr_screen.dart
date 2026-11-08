import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_event.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/save_qr_screen/widgets/pin_toggle_row.dart';
import 'package:qrwallet/screens/save_qr_screen/widgets/qr_preview_card.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_form_scaffold.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/bound_text_field.dart';
import 'package:qrwallet/widgets/entry_form_listener.dart';
import 'package:qrwallet/widgets/entry_form_style_section.dart';

/// Names and styles a scanned QR before saving it, or edits a saved QR entry.
class SaveQrScreen extends StatelessWidget {
  const SaveQrScreen({super.key, this.payload, this.existing});

  /// Scanned text for a new entry.
  final String? payload;

  /// The entry being edited, when editing.
  final EntryModel? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<EntryFormBloc>()
        ..add(
          EntryFormEvent.started(
            kind: EntryKind.qr,
            payload: payload,
            existing: existing,
          ),
        ),
      child: _SaveQrView(isEditing: existing != null),
    );
  }
}

class _SaveQrView extends StatelessWidget {
  const _SaveQrView({required this.isEditing});

  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EntryFormBloc>();

    return EntryFormListener(
      onSaved: () => isEditing ? context.pop() : context.go(AppRoutes.home),
      child: BlocBuilder<EntryFormBloc, EntryFormState>(
        buildWhen: (_, state) =>
            state is EntryFormSuccess || state is EntryFormLoading,
        builder: (context, state) {
          if (state is! EntryFormSuccess) {
            return const Scaffold(body: AppLoadingIndicator());
          }
          final draft = state.draft;
          return AppFormScaffold(
            title: isEditing ? 'Edit QR' : 'Save QR',
            fields: [
              QrPreviewCard(payload: draft.payload),
              BoundTextField(
                label: 'Name',
                value: draft.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onChanged: (name) =>
                    bloc.add(EntryFormEvent.nameChanged(name: name)),
              ),
              EntryFormStyleSection(draft: draft),
              PinToggleRow(
                value: draft.pinned,
                onChanged: (pinned) =>
                    bloc.add(EntryFormEvent.pinnedChanged(pinned: pinned)),
              ),
            ],
            actions: Row(
              children: [
                if (!isEditing) ...[
                  SizedBox(
                    width: AppSizes.secondaryButtonWidth,
                    child: AppButton(
                      label: 'Rescan',
                      variant: AppButtonVariant.secondary,
                      onPressed: () => context.pop(),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.v10),
                ],
                Expanded(
                  child: AppButton(
                    label: isEditing ? 'Save changes' : 'Save to wallet',
                    onPressed: state.canSave
                        ? () => bloc.add(const EntryFormEvent.submitted())
                        : null,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
