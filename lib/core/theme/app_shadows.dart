import 'package:flutter/painting.dart';

abstract final class AppShadows {
  /// Elevation/FAB
  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x4712141A),
      offset: Offset(0, 8),
      blurRadius: 20,
      spreadRadius: -2,
    ),
  ];

  /// Lift under the full-screen QR trading card.
  static const List<BoxShadow> tradingCard = [
    BoxShadow(
      color: Color(0x73000000),
      offset: Offset(0, 24),
      blurRadius: 48,
      spreadRadius: -6,
    ),
  ];

  /// Glow around the scanner's scan line.
  static const List<BoxShadow> scanLine = [
    BoxShadow(color: Color(0xD9FFB021), blurRadius: 14, spreadRadius: 1),
  ];
}
