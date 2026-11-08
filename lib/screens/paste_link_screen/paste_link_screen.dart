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
import 'package:qrwallet/screens/paste_link_screen/widgets/link_preview_card.dart';
import 'package:qrwallet/screens/paste_link_screen/widgets/paste_clipboard_button.dart';
import 'package:qrwallet/widgets/app_button.dart';
import 'package:qrwallet/widgets/app_form_scaffold.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';
import 'package:qrwallet/widgets/bound_text_field.dart';
import 'package:qrwallet/widgets/entry_form_listener.dart';
import 'package:qrwallet/widgets/entry_form_style_section.dart';

/// Turns a pasted link into a saved QR entry, or edits a saved link entry.
class PasteLinkScreen extends StatelessWidget {
  const PasteLinkScreen({super.key, this.existing});

  /// The entry being edited, when editing.
  final EntryModel? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<EntryFormBloc>()
        ..add(EntryFormEvent.started(kind: EntryKind.link, existing: existing)),
      child: _PasteLinkView(isEditing: existing != null),
    );
  }
}

class _PasteLinkView extends StatelessWidget {
  const _PasteLinkView({required this.isEditing});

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
            title: isEditing ? 'Edit link' : 'Paste link',
            fields: [
              BoundTextField(
                label: 'Link',
                value: draft.payload,
                hintText: 'https://',
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                onChanged: (payload) =>
                    bloc.add(EntryFormEvent.payloadChanged(payload: payload)),
              ),
              PasteClipboardButton(
                onPressed: () =>
                    bloc.add(const EntryFormEvent.pasteRequested()),
              ),
              if (draft.payload.trim().isNotEmpty)
                LinkPreviewCard(link: draft.payload.trim()),
              BoundTextField(
                label: 'Name',
                value: draft.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onChanged: (name) =>
                    bloc.add(EntryFormEvent.nameChanged(name: name)),
              ),
              EntryFormStyleSection(draft: draft),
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
