import 'package:freezed_annotation/freezed_annotation.dart';

part 'widget_picker_event.freezed.dart';

@freezed
sealed class WidgetPickerEvent with _$WidgetPickerEvent {
  /// [qrOnly] is true for widgets that can only draw QR entries.
  const factory WidgetPickerEvent.started({
    required int widgetId,
    required bool qrOnly,
  }) = WidgetPickerStarted;
  const factory WidgetPickerEvent.toggled({required int id}) =
      WidgetPickerToggled;
  const factory WidgetPickerEvent.saved() = WidgetPickerSaved;
}
