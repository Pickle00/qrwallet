import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'widget_picker_state.freezed.dart';

@freezed
sealed class WidgetPickerState with _$WidgetPickerState {
  const factory WidgetPickerState.initial() = WidgetPickerInitial;
  const factory WidgetPickerState.loading() = WidgetPickerLoading;
  const factory WidgetPickerState.success({
    required int widgetId,

    /// Entries this widget is able to show.
    required List<EntryModel> candidates,

    /// Ids of the candidates that are ticked.
    required List<int> selectedIds,

    /// True once at least one entry is ticked.
    required bool canSave,
  }) = WidgetPickerSuccess;

  /// The choice was stored and the widget redrawn.
  const factory WidgetPickerState.saved() = WidgetPickerSavedState;
  const factory WidgetPickerState.error({required String error}) =
      WidgetPickerError;
}
