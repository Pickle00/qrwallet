/// 4px-based spacing scale. `vN` is the raw N-pixel step from the design;
/// the semantic names alias the main steps.
abstract final class AppSpacing {
  static const double v2 = 2;
  static const double v3 = 3;
  static const double v4 = 4;
  static const double v6 = 6;
  static const double v8 = 8;
  static const double v10 = 10;
  static const double v11 = 11;
  static const double v12 = 12;
  static const double v14 = 14;
  static const double v16 = 16;
  static const double v18 = 18;
  static const double v20 = 20;
  static const double v22 = 22;
  static const double v24 = 24;
  static const double v26 = 26;
  static const double v32 = 32;
  static const double v36 = 36;
  static const double v48 = 48;

  static const double xs = v4;
  static const double s = v8;
  static const double m = v16;
  static const double l = v24;
  static const double xl = v32;
  static const double xxl = v48;

  /// Horizontal screen gutter used by every screen in the design.
  static const double gutter = v20;

  /// Bottom padding that keeps the last list item clear of the add button.
  static const double fabClearance = 96;
}
