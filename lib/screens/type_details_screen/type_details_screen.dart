import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_event.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/type_details_screen/widgets/details_preview_card.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_form_scaffold.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/bound_text_field.dart';
import 'package:qrwallet/widgets/entry_form_listener.dart';
import 'package:qrwallet/widgets/entry_form_style_section.dart';

/// Saves typed text, such as an email or account number, as a QR entry, or
/// edits a saved text entry.
class TypeDetailsScreen extends StatelessWidget {
  const TypeDetailsScreen({super.key, this.existing});

  /// The entry being edited, when editing.
  final EntryModel? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<EntryFormBloc>()
        ..add(EntryFormEvent.started(kind: EntryKind.text, existing: existing)),
      child: _TypeDetailsView(isEditing: existing != null),
    );
  }
}

class _TypeDetailsView extends StatelessWidget {
  const _TypeDetailsView({required this.isEditing});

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
            title: isEditing ? 'Edit details' : 'Type details',
            fields: [
              BoundTextField(
                label: 'Name',
                value: draft.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                onChanged: (name) =>
                    bloc.add(EntryFormEvent.nameChanged(name: name)),
              ),
              BoundTextField(
                label: 'Details',
                value: draft.payload,
                hintText: 'Email, account number, IBAN…',
                keyboardType: TextInputType.multiline,
                maxLines: null,
                onChanged: (payload) =>
                    bloc.add(EntryFormEvent.payloadChanged(payload: payload)),
              ),
              EntryFormStyleSection(draft: draft),
              DetailsPreviewCard(
                name: draft.name.trim().isEmpty ? 'Name' : draft.name.trim(),
                details: draft.payload.trim().isEmpty
                    ? 'Details'
                    : draft.payload.trim(),
              ),
            ],
            actions: AppButton(
              label: isEditing ? 'Save changes' : 'Save to wallet',
              onPressed: state.canSave
                  ? () => bloc.add(const EntryFormEvent.submitted())
                  : null,
            ),
          );
        },
      ),
    );
  }
}
