import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage._();

  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const _selectedTabKey = "selected_tab";
  static const String _tokenKey = 'auth_token';
  static const _themeKey = "theme_mode";
  static Future<void> saveToken(String token) async {
    await _storage.write(
      key: _tokenKey,
      value: token,
    );
  }
  static Future<void> saveDarkMode(
  bool value,
) async {
  await _storage.write(
    key: _themeKey,
    value: value.toString(),
  );
}
static Future<void> saveSelectedTab(int index) async {
  await _storage.write(
    key: _selectedTabKey,
    value: index.toString(),
  );
}

static Future<int> getSelectedTab() async {
  final value = await _storage.read(
    key: _selectedTabKey,
  );

  return int.tryParse(value ?? "0") ?? 0;
}
static Future<bool> isDarkMode() async {
  final value = await _storage.read(
    key: _themeKey,
  );

  return value == "true";
}

  static Future<String?> getToken() async {
    return await _storage.read(
      key: _tokenKey,
    );
  }

  static Future<void> deleteToken() async {
    await _storage.delete(
      key: _tokenKey,
    );
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}