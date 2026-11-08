import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_bloc.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_event.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_state.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/core/utils/settings_display_utils.dart';
import 'package:qrwallet/screens/settings_screen/widgets/privacy_note.dart';
import 'package:qrwallet/screens/settings_screen/widgets/theme_mode_row.dart';
import 'package:qrwallet/widgets/app_switch.dart';
import 'package:qrwallet/widgets/confirm_dialog.dart';
import 'package:qrwallet/widgets/settings_group.dart';
import 'package:qrwallet/widgets/settings_row.dart';

/// The scrolling sections of the Settings screen.
class SettingsList extends StatelessWidget {
  const SettingsList({super.key, required this.state});

  final SettingsSuccess state;

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final bloc = context.read<SettingsBloc>();
    final confirmed = await confirmDestructive(
      context,
      title: 'Delete all data?',
      message:
          'Every saved QR is removed from this device. This cannot be undone.',
      confirmLabel: 'Delete all',
    );
    if (confirmed) bloc.add(const SettingsEvent.deleteAllRequested());
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SettingsBloc>();
    final settings = state.settings;

    return IgnorePointer(
      // One long action at a time: backup, restore and delete.
      ignoring: state.busy,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gutter,
          AppSpacing.v4,
          AppSpacing.gutter,
          AppSpacing.l,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsGroup(
              label: 'Appearance',
              rows: [
                ThemeModeRow(
                  selected: settings.themeMode,
                  onSelected: (mode) =>
                      bloc.add(SettingsEvent.themeModeSelected(mode: mode)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.v14),
            SettingsGroup(
              label: 'Security',
              rows: [
                SettingsRow(
                  icon: AppIcons.lock18,
                  title: 'Biometric lock',
                  subtitle: 'Ask before opening the app',
                  trailing: AppSwitch(
                    value: settings.biometricLock,
                    semanticLabel: 'Biometric lock',
                    onChanged: (enabled) => bloc.add(
                      SettingsEvent.biometricLockToggled(enabled: enabled),
                    ),
                  ),
                ),
                SettingsRow(
                  icon: AppIcons.shield18,
                  title: 'Protected entries',
                  subtitle: protectedEntriesSubtitle(state.protectedCount),
                  trailing: const SettingsChevron(),
                  onTap: () => context.push(AppRoutes.protectedEntries),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.v14),
            SettingsGroup(
              label: 'Quick access',
              rows: [
                SettingsRow(
                  icon: AppIcons.sun18,
                  title: 'Boost brightness',
                  subtitle: 'Max brightness while a QR is open',
                  trailing: AppSwitch(
                    value: settings.boostBrightness,
                    semanticLabel: 'Boost brightness',
                    onChanged: (enabled) => bloc.add(
                      SettingsEvent.boostBrightnessToggled(enabled: enabled),
                    ),
                  ),
                ),
                SettingsRow(
                  icon: AppIcons.clock18,
                  title: 'Keep screen on',
                  subtitle: 'Screen stays awake while a QR is open',
                  trailing: AppSwitch(
                    value: settings.keepScreenOn,
                    semanticLabel: 'Keep screen on',
                    onChanged: (enabled) => bloc.add(
                      SettingsEvent.keepScreenOnToggled(enabled: enabled),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.v14),
            SettingsGroup(
              label: 'Data',
              rows: [
                SettingsRow(
                  icon: AppIcons.download18,
                  title: 'Back up to file',
                  subtitle: 'Export all entries as text',
                  trailing: const SettingsChevron(),
                  onTap: () => bloc.add(const SettingsEvent.backupRequested()),
                ),
                SettingsRow(
                  icon: AppIcons.upload18,
                  title: 'Restore from file',
                  subtitle: 'Import a backup',
                  trailing: const SettingsChevron(),
                  onTap: () => bloc.add(const SettingsEvent.restoreRequested()),
                ),
                SettingsRow(
                  icon: AppIcons.trash18,
                  title: 'Delete all data',
                  subtitle: 'Removes all saved QRs',
                  destructive: true,
                  onTap: () => _confirmDeleteAll(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.v14),
            const PrivacyNote(),
          ],
        ),
      ),
    );
  }
}
