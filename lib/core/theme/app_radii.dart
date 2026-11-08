import 'package:flutter/painting.dart';

/// Corner radius scale. `rN` is the raw N-pixel radius from the design.
abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;

  static const double r2 = 2;
  static const double r10 = 10;
  static const double r11 = 11;
  static const double r14 = 14;
  static const double r17 = 17;
  static const double r18 = 18;
  static const double r20 = 20;
  static const double r22 = 22;
  static const double r24 = 24;
  static const double r26 = 26;
  static const double r28 = 28;
  static const double r32 = 32;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);

  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(r28),
  );
}
