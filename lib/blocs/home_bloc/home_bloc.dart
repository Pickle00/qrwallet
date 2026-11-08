import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/blocs/home_bloc/home_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required EntriesRepo repo})
    : _repo = repo,
      super(const HomeState.initial()) {
    on<HomeStarted>(_onStarted);
    on<HomeGroupSelected>(_onGroupSelected);
    on<HomeSearchToggled>(_onSearchToggled);
    on<HomeQueryChanged>(_onQueryChanged);
    on<HomeEntryPinToggled>(_onEntryPinToggled);
    on<HomeEntryDeleted>(_onEntryDeleted);
  }

  final EntriesRepo _repo;

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    emit(const HomeState.loading());
    await emit.forEach<List<EntryModel>>(
      _repo.watchEntries(),
      onData: (entries) {
        final current = state;
        return _view(
          entries,
          group: current is HomeSuccess ? current.group : null,
          searching: current is HomeSuccess && current.searching,
          query: current is HomeSuccess ? current.query : '',
        );
      },
      onError: (error, _) => HomeState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: 'Could not load your QRs.',
        ),
      ),
    );
  }

  void _onGroupSelected(HomeGroupSelected event, Emitter<HomeState> emit) {
    final current = state;
    if (current is! HomeSuccess) return;
    emit(
      _view(
        current.entries,
        group: event.group,
        searching: current.searching,
        query: current.query,
      ),
    );
  }

  void _onSearchToggled(HomeSearchToggled event, Emitter<HomeState> emit) {
    final current = state;
    if (current is! HomeSuccess) return;
    emit(
      _view(
        current.entries,
        group: current.group,
        searching: !current.searching,
        query: '',
      ),
    );
  }

  void _onQueryChanged(HomeQueryChanged event, Emitter<HomeState> emit) {
    final current = state;
    if (current is! HomeSuccess) return;
    emit(
      _view(
        current.entries,
        group: current.group,
        searching: current.searching,
        query: event.query,
      ),
    );
  }

  Future<void> _onEntryPinToggled(
    HomeEntryPinToggled event,
    Emitter<HomeState> emit,
  ) async {
    final current = state;
    if (current is! HomeSuccess) return;
    try {
      await _repo.setPinned(event.entry.id, pinned: !event.entry.pinned);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not change the pin.',
      );
    } on NotFoundException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'This entry no longer exists.',
      );
    }
  }

  Future<void> _onEntryDeleted(
    HomeEntryDeleted event,
    Emitter<HomeState> emit,
  ) async {
    final current = state;
    if (current is! HomeSuccess) return;
    try {
      await _repo.deleteEntry(event.id);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not delete this entry.',
      );
    }
  }

  /// Reports a failed action without losing the list the user is looking at.
  void _failAndRestore(
    Emitter<HomeState> emit,
    HomeSuccess previous,
    Object error, {
    required String customMessage,
  }) {
    emit(
      HomeState.error(
        error: ErrorHandler.formatError(error, customMessage: customMessage),
      ),
    );
    emit(previous);
  }

  HomeState _view(
    List<EntryModel> entries, {
    required EntryGroup? group,
    required bool searching,
    required String query,
  }) {
    final needle = query.trim().toLowerCase();
    final isQuery = searching && needle.isNotEmpty;
    final inGroup = group == null
        ? entries
        : entries.where((entry) => entry.group == group).toList();

    final pinned = isQuery
        ? <EntryModel>[]
        : inGroup.where((entry) => entry.pinned).toList();
    final listed = isQuery
        ? entries
              .where((entry) => entry.name.toLowerCase().contains(needle))
              .toList()
        : inGroup.where((entry) => !entry.pinned).toList();

    return HomeState.success(
      entries: entries,
      group: group,
      searching: searching,
      query: query,
      pinned: pinned,
      listed: listed,
      total: isQuery ? listed.length : inGroup.length,
    );
  }
}
