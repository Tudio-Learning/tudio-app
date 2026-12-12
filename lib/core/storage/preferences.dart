import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Non-sensitive preferences storage boundary (e.g., UI locale, theme mode,
/// non-sensitive onboarding UI state).
///
/// Never store auth tokens, OTPs, PII, or license secrets here.
abstract interface class PreferencesService {
  Future<String?> getString(String key);
  Future<void> setString(String key, String value);
  Future<bool?> getBool(String key);
  Future<void> setBool(String key, {required bool value});
  Future<void> remove(String key);
}

abstract final class PreferenceKeys {
  static const String preferredLocaleCode = 'preferred_locale_code';
  static const String hasSeenWelcome = 'has_seen_welcome';
}

class SharedPreferencesService implements PreferencesService {
  SharedPreferencesService({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _prefs;

  @override
  Future<String?> getString(String key) => _prefs.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  @override
  Future<bool?> getBool(String key) => _prefs.getBool(key);

  @override
  Future<void> setBool(String key, {required bool value}) =>
      _prefs.setBool(key, value);

  @override
  Future<void> remove(String key) => _prefs.remove(key);
}

final preferencesProvider = Provider<PreferencesService>((ref) {
  return SharedPreferencesService();
});
