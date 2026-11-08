import 'package:flutter/animation.dart';

abstract final class AppMotion {
  static const Duration short = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 250);
  static const Duration long = Duration(milliseconds: 400);

  /// One full pass of the scanner's scan line.
  static const Duration scanSweep = Duration(milliseconds: 1800);

  static const Curve standard = Curves.easeInOutCubic;
  static const Curve entrance = Curves.easeOut;
  static const Curve exit = Curves.easeIn;
}
