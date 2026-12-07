import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/apps.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/data/settings_store.dart';
import 'package:people_book/screens/favourites_screen.dart';
import 'package:people_book/widgets/load_error.dart';
import 'package:people_book/widgets/people_list.dart';

class PeopleScreen extends StatelessWidget {
  const PeopleScreen(this.store, {super.key});

  final SettingsStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("People"),
        actions: [
          TextButton(
            child: const Text("Favourites"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavouritesScreen(),
                ),
              );
            },
          ),
          TextButton(
            child: const Text("Settings"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsApp(store)),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<PeopleCubit, PeopleState>(
        builder: (context, state) => switch (state) {
          PeopleLoading() => const Center(child: CircularProgressIndicator()),
          PeopleLoaded(:final people) => Center(
            child: RefreshIndicator(
              onRefresh: () async {
                await context.read<PeopleCubit>().refresh();
              },
              child: PeopleListWidget(
                people,
                onLoadMore: context.read<PeopleCubit>().loadMore,
                isLoadingMore: state.loadingMore,
              ),
            ),
          ),
          PeopleError(:final message) => Center(
            child: LoadErrorWidget(
              onRetry: context.read<PeopleCubit>().load,
              errorMessage: message,
            ),
          ),
        },
      ),
    );
  }
}
