import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_event.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_state.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/models/app_settings_model.dart';
import 'package:qrwallet/repositories/settings_repo/settings_repo.dart';

/// Follows the theme choice from Settings so the whole app can restyle itself.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc({required SettingsRepo settingsRepo})
    : _settingsRepo = settingsRepo,
      super(const ThemeState.initial()) {
    on<ThemeStarted>(_onStarted);
  }

  final SettingsRepo _settingsRepo;

  Future<void> _onStarted(ThemeStarted event, Emitter<ThemeState> emit) async {
    emit(const ThemeState.loading());
    await emit.forEach<AppSettingsModel>(
      _settingsRepo.watchSettings(),
      onData: (settings) => ThemeState.success(themeMode: settings.themeMode),
      onError: (error, _) => ThemeState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: 'Could not load the theme.',
        ),
      ),
    );
  }
}
