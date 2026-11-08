import 'package:flutter/painting.dart';
import 'package:qrwallet/models/entry_color.dart';

/// Three tones of one entry accent: the saturated color, a soft tile
/// background and a faint wash for list rows.
class EntryTint {
  const EntryTint({
    required this.solid,
    required this.soft,
    required this.wash,
  });

  final Color solid;
  final Color soft;
  final Color wash;
}

abstract final class EntryPalette {
  static const Map<EntryColor, EntryTint> light = {
    EntryColor.slate: EntryTint(
      solid: Color(0xFF12141A),
      soft: Color(0xFFE4E7EC),
      wash: Color(0xFFF1F3F5),
    ),
    EntryColor.red: EntryTint(
      solid: Color(0xFFFF3B30),
      soft: Color(0xFFFFD3CF),
      wash: Color(0xFFFFF0EE),
    ),
    EntryColor.orange: EntryTint(
      solid: Color(0xFFFF8A00),
      soft: Color(0xFFFFDCB0),
      wash: Color(0xFFFFF4E3),
    ),
    EntryColor.green: EntryTint(
      solid: Color(0xFF14C35F),
      soft: Color(0xFFC9F5DA),
      wash: Color(0xFFEBFBF1),
    ),
    EntryColor.teal: EntryTint(
      solid: Color(0xFF00C2C7),
      soft: Color(0xFFC2F0F2),
      wash: Color(0xFFE5F9FA),
    ),
    EntryColor.blue: EntryTint(
      solid: Color(0xFF2F6BFF),
      soft: Color(0xFFD0DCFF),
      wash: Color(0xFFEBF0FF),
    ),
    EntryColor.purple: EntryTint(
      solid: Color(0xFF8B3DFF),
      soft: Color(0xFFE3D2FF),
      wash: Color(0xFFF4ECFF),
    ),
    EntryColor.pink: EntryTint(
      solid: Color(0xFFFF2D9B),
      soft: Color(0xFFFFD0E8),
      wash: Color(0xFFFFF0F7),
    ),
  };

  static const Map<EntryColor, EntryTint> dark = {
    EntryColor.slate: EntryTint(
      solid: Color(0xFFF3F4F6),
      soft: Color(0xFF2A2D36),
      wash: Color(0xFF1E2026),
    ),
    EntryColor.red: EntryTint(
      solid: Color(0xFFFF5A4F),
      soft: Color(0xFF4D211F),
      wash: Color(0xFF2B1A19),
    ),
    EntryColor.orange: EntryTint(
      solid: Color(0xFFFF9F33),
      soft: Color(0xFF4D2D0D),
      wash: Color(0xFF2B2012),
    ),
    EntryColor.green: EntryTint(
      solid: Color(0xFF34E07A),
      soft: Color(0xFF11402A),
      wash: Color(0xFF12261B),
    ),
    EntryColor.teal: EntryTint(
      solid: Color(0xFF22D8DD),
      soft: Color(0xFF0F3E40),
      wash: Color(0xFF122527),
    ),
    EntryColor.blue: EntryTint(
      solid: Color(0xFF5B8CFF),
      soft: Color(0xFF1A2C5C),
      wash: Color(0xFF151D33),
    ),
    EntryColor.purple: EntryTint(
      solid: Color(0xFFA366FF),
      soft: Color(0xFF34205C),
      wash: Color(0xFF221A33),
    ),
    EntryColor.pink: EntryTint(
      solid: Color(0xFFFF5CB4),
      soft: Color(0xFF50173A),
      wash: Color(0xFF2B1624),
    ),
  };
}
