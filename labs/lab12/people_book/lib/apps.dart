import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/data/people_api.dart';
import 'package:people_book/screens/people_screen.dart';

class PeopleApp extends StatelessWidget {
  const PeopleApp({super.key});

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
