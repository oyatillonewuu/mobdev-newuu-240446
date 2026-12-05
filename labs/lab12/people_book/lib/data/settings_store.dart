import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore {
  SettingsStore(this._prefs);

  final SharedPreferences _prefs;

  static const _kDarkMode = "dark_mode";
  static const _kPageSize = "page_size";
  static const _kNationalities = "nationalities";
  static const _kSeed = "seed";

  bool get darkMode => _prefs.getBool(_kDarkMode) ?? false;
  Future<void> setDarkMode(bool value) => _prefs.setBool(_kDarkMode, value);

  int get pageSize => _prefs.getInt(_kPageSize) ?? 20;
  Future<void> setPageSize(int value) => _prefs.setInt(_kPageSize, value);

  List<String> get nationalities => _prefs.getStringList(_kNationalities) ?? [];
  Future<void> setNationalities(List<String> nationalities) =>
      _prefs.setStringList(_kNationalities, nationalities);

  String get seed {
    String? seed = _prefs.getString(_kSeed);
    if (seed == null) {
      // NOTE:
      //  The task says to create one if seed
      //  does not exist yet. But if write is async,
      //  this getter must be so.
      //  But the notes themselves say reads are
      //  sync.
      //
      //  I went to Claude to ask if the task is
      //  inconsistent with the notes. It said
      //  there is conflation and that the write
      //  does not need to be awaited.
      //
      //  The risk of unawaiting is that if process
      //  crashes before the write is flushed to
      //  the disk, the app will have a different
      //  seed on the next launch. But since this
      //  is an assignment, I accept that to comply
      //  to the notes/task requirements.
      seed = DateTime.now().millisecondsSinceEpoch.toString();
      setSeed(seed);
    }
    return seed;
  }

  Future<void> setSeed(String seed) => _prefs.setString(_kSeed, seed);

  Future<void> reset() async {
    await _prefs.remove(_kDarkMode);
    await _prefs.remove(_kPageSize);
    await _prefs.remove(_kNationalities);
    await _prefs.remove(_kSeed);
  }
}
