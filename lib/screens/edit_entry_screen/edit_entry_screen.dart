import 'package:flutter/material.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/paste_link_screen/paste_link_screen.dart';
import 'package:qrwallet/screens/save_qr_screen/save_qr_screen.dart';
import 'package:qrwallet/screens/type_details_screen/type_details_screen.dart';

/// Opens the same form that created [entry], filled in with its values.
class EditEntryScreen extends StatelessWidget {
  const EditEntryScreen({super.key, required this.entry});

  final EntryModel entry;

  @override
  Widget build(BuildContext context) {
    return switch (entry.kind) {
      EntryKind.qr => SaveQrScreen(existing: entry),
      EntryKind.link => PasteLinkScreen(existing: entry),
      EntryKind.text => TypeDetailsScreen(existing: entry),
    };
  }
}
