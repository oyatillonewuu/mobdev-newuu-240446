import 'package:flutter/material.dart';
import 'package:people_book/cubit/settings_cubit.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget(
    this.settings, {
    super.key,
    required this.onSetDarkMode,
    required this.onSetPageSize,
    required this.onReset,
  });

  final Settings settings;
  final Future<void> Function(bool) onSetDarkMode;
  final Future<void> Function(int) onSetPageSize;
  final Future<void> Function() onReset;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      spacing: 40.0,
      children: [
        SwitchListTile(
          title: const Text("Dark mode"),
          value: settings.darkMode,
          onChanged: (value) {
            onSetDarkMode(value);
          },
        ),
        Row(
          mainAxisAlignment: .center,
          children: [
            for (final pageSize in [10, 20, 50])
              TextButton(
                onPressed: () {
                  onSetPageSize(pageSize);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: (settings.pageSize == pageSize)
                      ? Colors.purple
                      : Colors.grey,
                  foregroundColor: Colors.white,
                ),
                child: Text(pageSize.toString()),
              ),
          ],
        ),
        ElevatedButton(onPressed: onReset, child: const Text("Reset")),
      ],
    );
  }
}
