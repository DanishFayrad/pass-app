import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static const String masterPasswordKey = "MASTER_PASSWORD";

  static Future<void> saveMasterPassword(String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(masterPasswordKey, password);
  }

  static Future<String?> getMasterPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(masterPasswordKey);
  }

  static Future<bool> hasMasterPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(masterPasswordKey);
  }
}
//logic i made to use for master password