import 'package:flutter/material.dart' show ThemeMode;
import 'package:qrwallet/models/app_theme_mode.dart';

/// Second line of the "Protected entries" row.
String protectedEntriesSubtitle(int count) => switch (count) {
  0 => 'No protected entries',
  1 => '1 entry needs biometrics',
  _ => '$count entries need biometrics',
};

String themeModeLabel(AppThemeMode mode) => switch (mode) {
  AppThemeMode.light => 'Light',
  AppThemeMode.dark => 'Dark',
  AppThemeMode.system => 'System',
};

/// The Flutter theme mode for a stored choice.
ThemeMode flutterThemeMode(AppThemeMode mode) => switch (mode) {
  AppThemeMode.light => ThemeMode.light,
  AppThemeMode.dark => ThemeMode.dark,
  AppThemeMode.system => ThemeMode.system,
};
