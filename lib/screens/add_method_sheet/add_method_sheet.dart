import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_event.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/router/app_routes.dart';
import 'package:qrwallet/core/theme/app_colors.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/core/theme/app_spacing.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/screens/add_method_sheet/widgets/add_help_note.dart';
import 'package:qrwallet/screens/add_method_sheet/widgets/add_method_option.dart';
import 'package:qrwallet/widgets/sheet_handle.dart';

Future<void> showAddMethodSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => BlocProvider(
      create: (_) => sl<ScanBloc>(),
      child: const AddMethodSheet(),
    ),
  );
}

class AddMethodSheet extends StatelessWidget {
  const AddMethodSheet({super.key});

  /// Closes the sheet, then opens [route] on the screen underneath it.
  void _open(BuildContext context, String route) {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.push(route);
  }

  void _onScanState(BuildContext context, ScanState state) {
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (state is ScanSuccess) {
      Navigator.of(context).pop();
      router.push(AppRoutes.saveQr, extra: state.payload);
    } else if (state is ScanError) {
      Navigator.of(context).pop();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(state.error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<ScanBloc, ScanState>(
      listener: _onScanState,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            AppSpacing.v10,
            AppSpacing.gutter,
            AppSpacing.m,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: SheetHandle()),
              const SizedBox(height: AppSpacing.m),
              Text('Add to wallet', style: textTheme.titleLarge),
              const SizedBox(height: AppSpacing.v2),
              Text(
                'Choose how to save your code',
                style: textTheme.bodyMedium?.copyWith(color: colors.ink2),
              ),
              const SizedBox(height: AppSpacing.m),
              Row(
                children: [
                  Expanded(
                    child: AddMethodOption(
                      icon: AppIcons.scan20,
                      accent: EntryColor.blue,
                      title: 'Scan QR',
                      subtitle: 'Use the camera',
                      onTap: () => _open(context, AppRoutes.scan),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.v12),
                  Expanded(
                    child: AddMethodOption(
                      icon: AppIcons.image20,
                      accent: EntryColor.purple,
                      title: 'From gallery',
                      subtitle: 'Import a screenshot',
                      onTap: () => context.read<ScanBloc>().add(
                        const ScanEvent.galleryRequested(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.v12),
              Row(
                children: [
                  Expanded(
                    child: AddMethodOption(
                      icon: AppIcons.link20,
                      accent: EntryColor.teal,
                      title: 'Paste link',
                      subtitle: 'Any link',
                      onTap: () => _open(context, AppRoutes.pasteLink),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.v12),
                  Expanded(
                    child: AddMethodOption(
                      icon: AppIcons.type20,
                      accent: EntryColor.orange,
                      title: 'Type details',
                      subtitle: 'Email, account no.',
                      onTap: () => _open(context, AppRoutes.typeDetails),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.m),
              const AddHelpNote(),
            ],
          ),
        ),
      ),
    );
  }
}
