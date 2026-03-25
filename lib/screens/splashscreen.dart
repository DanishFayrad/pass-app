import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:password_manager/screens/login_screen.dart';
import 'package:password_manager/screens/onboarding_screens/obs1.dart';
import 'package:password_manager/services/shared_prefs_service.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1C),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [

            /// Center Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  /// App Icon
                  Image.asset(
                    'assets/images/iCON.png',
                    height: 120,
                  ),

                  const SizedBox(height: 18),

                  /// Title
                  const Text(
                    "Password Manager",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),

            /// Bottom Section
            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                children: const [

                  Text(
                    "Powered by ❤️",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "DEVSRANK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  SizedBox(height: 14),

                  SizedBox(
                    width: 90,
                    child: LinearProgressIndicator(
                      minHeight: 3,
                      backgroundColor: Colors.white24,
                      valueColor:
                      AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));

    final bool hasPassword = await SharedPrefsService.hasMasterPassword();

    if (hasPassword) {
      // Already set up → go to LoginScreen (master password entry)
      Get.off(() => LoginScreen(), transition: Transition.fadeIn);
    } else {
      // First time ever → go to onboarding
      Get.off(() => const Obs1Screen(), transition: Transition.fadeIn);
    }
  }
}