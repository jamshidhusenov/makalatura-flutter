import 'package:shared_preferences/shared_preferences.dart';

class SecureStorageService {
  static final SecureStorageService _instance =
      SecureStorageService._internal();
  factory SecureStorageService() => _instance;

  SecureStorageService._internal();

  SharedPreferences? _sharedPreferences;

  /// Initialize shared preferences
  Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  /// Writes value to storage
  Future<void> write({required String key, required String? value}) async {
    if (_sharedPreferences == null) {
      await init();
    }
    if (value == null) {
      await _sharedPreferences?.remove(key);
    } else {
      await _sharedPreferences?.setString(key, value);
    }
  }

  /// Reads value from storage
  Future<String?> read({required String key}) async {
    if (_sharedPreferences == null) {
      await init();
    }
    return _sharedPreferences?.getString(key);
  }

  /// Deletes value from storage
  Future<void> delete({required String key}) async {
    if (_sharedPreferences == null) {
      await init();
    }
    await _sharedPreferences?.remove(key);
  }

  /// Deletes all values from storage
  Future<void> deleteAll() async {
    if (_sharedPreferences == null) {
      await init();
    }
    // Only clear keys related to secure storage, not all shared preferences
    // You might want to use a prefix for secure storage keys if you
    // use shared preferences elsewhere
    final allKeys = _sharedPreferences?.getKeys() ?? {};
    for (final key in allKeys) {
      await _sharedPreferences?.remove(key);
    }
  }

  /// Retrieves all values from storage
  Future<Map<String, String>> readAll() async {
    if (_sharedPreferences == null) {
      await init();
    }
    final allKeys = _sharedPreferences?.getKeys() ?? {};
    final result = <String, String>{};
    for (final key in allKeys) {
      final value = _sharedPreferences?.getString(key);
      if (value != null) {
        result[key] = value;
      }
    }
    return result;
  }
}
