import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_state.dart';

/// Reacts to the entry form's one-shot states: closes the screen once saved and
/// shows a snackbar when a paste or save fails.
class EntryFormListener extends StatelessWidget {
  const EntryFormListener({
    super.key,
    required this.onSaved,
    required this.child,
  });

  final VoidCallback onSaved;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<EntryFormBloc, EntryFormState>(
      listener: (context, state) {
        if (state is EntryFormSaved) {
          onSaved();
        } else if (state is EntryFormError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      child: child,
    );
  }
}
