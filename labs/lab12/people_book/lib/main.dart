import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/apps.dart';
import 'package:people_book/data/settings_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Observer extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    // TODO: implement onChange
    super.onChange(bloc, change);

    print("${bloc.runtimeType}, $change");
  }
}

void main() async {
  Bloc.observer = Observer();

  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MaterialApp(
      home: PeopleBookApp(settings: SettingsStore(prefs)),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        //  Copy-pasted from far-previous lab; enables pull-to-refresh on linux
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      theme: ThemeData(brightness: Brightness.light),
      darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: (SettingsStore(prefs).darkMode)
          ? ThemeMode.dark
          : ThemeMode.light,
      debugShowCheckedModeBanner: false,
    ),
  );
}
