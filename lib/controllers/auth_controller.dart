import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:password_manager/screens/main_screen.dart'; // ✅ changed
import '../services/shared_prefs_service.dart';
import '../utils/hash_util.dart';

class AuthController extends GetxController {

  final TextEditingController passwordController = TextEditingController();

  var isLoading = false.obs;

  Future<void> login() async {

    if (passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter master password",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    String enteredHash = HashUtil.hashPassword(passwordController.text);
    String? savedHash = await SharedPrefsService.getMasterPassword();

    isLoading.value = false;

    if (enteredHash == savedHash) {
      Get.snackbar(
        "Success",
        "Login Successful",
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAll(() => const MainScreen()); // ✅ changed
    } else {
      Get.snackbar(
        "Error",
        "Incorrect master password",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}