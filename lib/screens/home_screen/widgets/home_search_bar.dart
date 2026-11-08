import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_event.dart';
import 'package:qrwallet/widgets/app_search_field.dart';

/// Search box shown in place of the group tabs while searching.
class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSearchField(
      controller: _controller,
      hintText: 'Search your QRs',
      autofocus: true,
      onChanged: (query) =>
          context.read<HomeBloc>().add(HomeEvent.queryChanged(query: query)),
    );
  }
}
