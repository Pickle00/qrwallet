import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/blocs/home_bloc/home_state.dart';
import 'package:qrwallet/core/di/injection.dart';
import 'package:qrwallet/core/theme/app_icons.dart';
import 'package:qrwallet/screens/add_method_sheet/add_method_sheet.dart';
import 'package:qrwallet/screens/home_screen/widgets/home_content.dart';
import 'package:qrwallet/widgets/adaptive_body.dart';
import 'package:qrwallet/widgets/app_error_view.dart';
import 'package:qrwallet/widgets/app_fab.dart';
import 'package:qrwallet/widgets/app_loading_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.openAddSheet = false});

  /// Open the add-a-QR sheet once the screen shows, as the app-icon
  /// "Add new QR" shortcut asks.
  final bool openAddSheet;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.openAddSheet) _openAddSheetAfterFirstFrame();
  }

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.openAddSheet && !oldWidget.openAddSheet) {
      _openAddSheetAfterFirstFrame();
    }
  }

  void _openAddSheetAfterFirstFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) showAddMethodSheet(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(const HomeEvent.started()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AppFab(
        label: 'Add',
        icon: AppIcons.plus22,
        onPressed: () => showAddMethodSheet(context),
      ),
      body: SafeArea(
        bottom: false,
        child: AdaptiveBody(
          child: BlocConsumer<HomeBloc, HomeState>(
            // A failed action keeps the list on screen and only shows a message.
            listenWhen: (previous, current) =>
                previous is HomeSuccess && current is HomeError,
            listener: (context, state) {
              if (state is HomeError) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
            buildWhen: (previous, current) =>
                !(previous is HomeSuccess && current is HomeError),
            builder: (context, state) {
              if (state is HomeSuccess) return HomeContent(state: state);
              if (state is HomeError) {
                return AppErrorView(
                  message: state.error,
                  onRetry: () =>
                      context.read<HomeBloc>().add(const HomeEvent.started()),
                );
              }
              return const AppLoadingIndicator();
            },
          ),
        ),
      ),
    );
  }
}
