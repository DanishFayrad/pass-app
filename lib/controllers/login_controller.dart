import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/login_item.dart';


class LoginController extends GetxController {
  final RxList<LoginItem> loginItems = <LoginItem>[].obs;

  static const String _storageKey = 'login_items';

  @override
  void onInit() {
    super.onInit();
    loadItems();
  }

  Future<void> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_storageKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      loginItems.value = jsonList.map((e) => LoginItem.fromJson(e)).toList();
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(loginItems.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, jsonString);
  }

  Future<void> addItem(LoginItem item) async {
    loginItems.add(item);
    await _saveToPrefs();
  }

  Future<void> updateItem(LoginItem updatedItem) async {
    final index = loginItems.indexWhere((e) => e.id == updatedItem.id);
    if (index != -1) {
      loginItems[index] = updatedItem;
      loginItems.refresh();
      await _saveToPrefs();
    }
  }

  Future<void> deleteItem(String id) async {
    loginItems.removeWhere((e) => e.id == id);
    await _saveToPrefs();
  }

  Future<void> toggleFavourite(String id) async {
    final index = loginItems.indexWhere((e) => e.id == id);
    if (index != -1) {
      loginItems[index] = loginItems[index].copyWith(
        isFavourite: !loginItems[index].isFavourite,
      );
      loginItems.refresh();
      await _saveToPrefs();
    }
  }
}
