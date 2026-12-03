abstract final class AppRoutes {
  static const String home = '/';

  /// Camera scanner.
  static const String scan = '/scan';

  /// Save a scanned QR. `extra`: the scanned text as a `String`.
  static const String saveQr = '/save-qr';

  static const String pasteLink = '/paste-link';
  static const String typeDetails = '/type-details';

  /// Query flag on [home]: open the add-a-QR sheet as soon as it shows.
  static const String addQuery = 'add';

  static const String settings = '/settings';
  static const String protectedEntries = '/settings/protected';

  /// Edit a saved entry. `extra`: the `EntryModel` to edit.
  static const String edit = '/edit';

  static const String widgetIdParam = 'id';
  static const String widgetPickerSegment = 'widget/:$widgetIdParam';

  /// Query flag: the widget can only show QR entries.
  static const String qrOnlyQuery = 'qr';

  static const String entryIdParam = 'id';
  static const String entrySegment = 'entry/:$entryIdParam';

  static String entryPath(int id) => '/entry/$id';
}
