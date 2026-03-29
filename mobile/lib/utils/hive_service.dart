import 'package:hive/hive.dart';

class HiveService {
  static const String _tokenBoxName = 'auth_box';
  static const String _tokenKey = 'access_token';

  static Future<void> saveToken(String token) async {
    final box = await Hive.openBox(_tokenBoxName);
    await box.put(_tokenKey, token);
  }

  static Future<String?> getToken() async {
    final box = await Hive.openBox(_tokenBoxName);
    return box.get(_tokenKey) as String?;
  }

  static Future<void> clearToken() async {
    final box = await Hive.openBox(_tokenBoxName);
    await box.delete(_tokenKey);
  }
}
