import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_motion.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/screens/display_screen/display_screen.dart';
import 'package:qrwallet/screens/edit_entry_screen/edit_entry_screen.dart';
import 'package:qrwallet/screens/home_screen/home_screen.dart';
import 'package:qrwallet/screens/paste_link_screen/paste_link_screen.dart';
import 'package:qrwallet/screens/protected_entries_screen/protected_entries_screen.dart';
import 'package:qrwallet/screens/save_qr_screen/save_qr_screen.dart';
import 'package:qrwallet/screens/scan_screen/scan_screen.dart';
import 'package:qrwallet/screens/settings_screen/settings_screen.dart';
import 'package:qrwallet/screens/type_details_screen/type_details_screen.dart';
import 'package:qrwallet/screens/widget_picker_screen/widget_picker_screen.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => HomeScreen(
          openAddSheet: state.uri.queryParameters[AppRoutes.addQuery] == '1',
        ),
        routes: [
          // Nested so that opening one of these from outside the app (a
          // widget) still has the home screen below it.
          GoRoute(
            path: AppRoutes.widgetPickerSegment,
            redirect: (context, state) =>
                _widgetId(state) == null ? AppRoutes.home : null,
            builder: (context, state) => WidgetPickerScreen(
              widgetId: _widgetId(state)!,
              qrOnly: state.uri.queryParameters[AppRoutes.qrOnlyQuery] == '1',
            ),
          ),
          GoRoute(
            path: AppRoutes.entrySegment,
            redirect: (context, state) =>
                _entryId(state) == null ? AppRoutes.home : null,
            // Not opaque: a QR entry floats over the screen it was opened from.
            pageBuilder: (context, state) => CustomTransitionPage<void>(
              key: state.pageKey,
              opaque: false,
              transitionDuration: AppMotion.medium,
              reverseTransitionDuration: AppMotion.short,
              child: DisplayScreen(id: _entryId(state)!),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) =>
                      FadeTransition(
                        opacity: CurvedAnimation(
                          parent: animation,
                          curve: AppMotion.entrance,
                          reverseCurve: AppMotion.exit,
                        ),
                        child: child,
                      ),
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.scan,
        builder: (context, state) => const ScanScreen(),
      ),
      GoRoute(
        path: AppRoutes.saveQr,
        // Opened without a scanned code (a restored session, for example).
        redirect: (context, state) =>
            state.extra is String ? null : AppRoutes.home,
        builder: (context, state) =>
            SaveQrScreen(payload: state.extra as String),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.protectedEntries,
        builder: (context, state) => const ProtectedEntriesScreen(),
      ),
      GoRoute(
        path: AppRoutes.pasteLink,
        builder: (context, state) => const PasteLinkScreen(),
      ),
      GoRoute(
        path: AppRoutes.typeDetails,
        builder: (context, state) => const TypeDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.edit,
        redirect: (context, state) =>
            state.extra is EntryModel ? null : AppRoutes.home,
        builder: (context, state) =>
            EditEntryScreen(entry: state.extra as EntryModel),
      ),
    ],
  );

  static int? _widgetId(GoRouterState state) =>
      int.tryParse(state.pathParameters[AppRoutes.widgetIdParam] ?? '');

  static int? _entryId(GoRouterState state) =>
      int.tryParse(state.pathParameters[AppRoutes.entryIdParam] ?? '');
}
