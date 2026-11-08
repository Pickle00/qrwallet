import 'package:flutter/material.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/widgets/entry_tile.dart';

/// Large tile above the entry name.
class DisplayTitleBlock extends StatelessWidget {
  const DisplayTitleBlock({super.key, required this.entry});

  final EntryModel entry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EntryTile(
          emoji: entry.emoji,
          name: entry.name,
          color: entry.color,
          size: EntryTileSize.hero,
        ),
        const SizedBox(height: AppSpacing.v10),
        Text(
          entry.name,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }
}
