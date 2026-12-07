import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_book/cubit/settings_cubit.dart';
import 'package:people_book/widgets/settings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) => switch (state) {
          SettingsLoaded(:final settings) => Center(
            child: SettingsWidget(
              settings,
              onReset: context.read<SettingsCubit>().reset,
              onSetDarkMode: context.read<SettingsCubit>().setDarkMode,
              onSetPageSize: context.read<SettingsCubit>().setPageSize,
            ),
          ),
          SettingsUpdateError(:final settings, :final message) => () {
            return Center(
              child: SettingsWidget(
                settings,
                onReset: context.read<SettingsCubit>().reset,
                onSetDarkMode: context.read<SettingsCubit>().setDarkMode,
                onSetPageSize: context.read<SettingsCubit>().setPageSize,
              ),
            );
          }(),
          SettingsUpdating(:final settings) => () {
            return Center(
              child: SettingsWidget(
                settings,
                onReset: context.read<SettingsCubit>().reset,
                onSetDarkMode: context.read<SettingsCubit>().setDarkMode,
                onSetPageSize: context.read<SettingsCubit>().setPageSize,
              ),
            );
          }(),
        },
      ),
    );
  }
}
