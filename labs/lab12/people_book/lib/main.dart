import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/apps.dart';

class Observer extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    // TODO: implement onChange
    super.onChange(bloc, change);

    print("${bloc.runtimeType}, $change");
  }
}

void main() {
  Bloc.observer = Observer();
  runApp(
    MaterialApp(
      home: const PeopleApp(),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        //  Copy-pasted from far-previous lab; enables pull-to-refresh on linux
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      debugShowCheckedModeBanner: false,
    ),
  );
}
