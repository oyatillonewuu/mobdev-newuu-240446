import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/data/people_api.dart';
import 'package:people_book/data/settings_store.dart';
import 'package:people_book/screens/people_screen.dart';

class PeopleBookApp extends StatelessWidget {
  const PeopleBookApp({super.key, required this.settings});

  final SettingsStore settings;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => PeopleApi(),
      child: BlocProvider<PeopleCubit>(
        create: (context) => PeopleCubit(context.read<PeopleApi>())..load(),
        child: const PeopleScreen(),
      ),
    );
  }
}
