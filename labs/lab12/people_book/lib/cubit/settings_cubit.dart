import 'package:bloc/bloc.dart';
import 'package:people_book/data/settings_store.dart';

class Settings {
  const Settings({
    required this.darkMode,
    required this.pageSize,
    required this.nationalities,
    required this.seed,
  });

  final bool darkMode;
  final int pageSize;
  final List<String> nationalities;
  final String seed;

  Settings copyWith({
    bool? darkMode,
    int? pageSize,
    List<String>? nationalities,
    String? seed,
  }) {
    return Settings(
      darkMode: darkMode ?? this.darkMode,
      pageSize: pageSize ?? this.pageSize,
      nationalities: nationalities ?? this.nationalities,
      seed: seed ?? this.seed,
    );
  }

  factory Settings.fromStore(SettingsStore store) {
    return Settings(
      darkMode: store.darkMode,
      pageSize: store.pageSize,
      nationalities: store.nationalities,
      seed: store.seed,
    );
  }
}

sealed class SettingsState {
  const SettingsState();
}

final class SettingsLoaded extends SettingsState {
  const SettingsLoaded(this.settings);

  final Settings settings;
}

final class SettingsUpdating extends SettingsState {
  const SettingsUpdating(this.settings);

  final Settings settings;
}

final class SettingsUpdateError extends SettingsState {
  const SettingsUpdateError(this.settings, {required this.message});

  final Settings settings;
  final String message;
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._store)
    : super(SettingsLoaded(Settings.fromStore(_store)));

  final SettingsStore _store;

  Future<void> setDarkMode(bool value) async {
    await handleUpdate((oldSettings) async {
      await _store.setDarkMode(value);
    });
  }

  Future<void> setPageSize(int pageSize) async {
    await handleUpdate((_) async => await _store.setPageSize(pageSize));
  }

  Future<void> reset() async {
    await handleUpdate((_) async {
      await _store.setPageSize(20);
      await _store.setNationalities([]);
      await _store.setDarkMode(false);
    });
  }

  Future<void> handleUpdate(
    Future<void> Function(Settings oldSettings) customChangeHandler,
  ) async {
    if (state is SettingsUpdating) return;

    final Settings oldSettings;

    if (state is SettingsLoaded) {
      oldSettings = (state as SettingsLoaded).settings;
    } else {
      oldSettings = (state as SettingsUpdateError).settings;
    }

    if (isClosed) return;

    emit(SettingsUpdating(oldSettings));

    try {
      await customChangeHandler(oldSettings);

      if (isClosed) return;
      emit(SettingsLoaded(Settings.fromStore(_store)));
    } catch (e) {
      if (!isClosed) {
        emit(SettingsUpdateError(oldSettings, message: e.toString()));
      }
    }
  }
}
