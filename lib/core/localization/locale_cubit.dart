import '../manager/app_imports.dart';

/// The language shown to the parent. Starts in Arabic and is remembered on
/// their device.
@lazySingleton
class LocaleCubit extends Cubit<Locale> {
  static const String _key = 'language';
  static const Locale arabic = Locale('ar');
  static const Locale english = Locale('en');

  final SharedPreferences _preferences;

  LocaleCubit(this._preferences)
    : super(_preferences.getString(_key) == 'en' ? english : arabic);

  Future<void> toggle() async {
    final next = state == arabic ? english : arabic;
    emit(next);
    await _preferences.setString(_key, next.languageCode);
  }
}
