import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:password_manager/screens/login_screen.dart';
import '../constants/AppColors.dart';
import '../widgets/primary_button.dart';
import '../widgets/step_item.dart';
import 'onboarding_screens/obs3.dart';

class AutofillInstructionScreen extends StatelessWidget {
  const AutofillInstructionScreen({super.key});

  static const List<String> _steps = [
    "Go to your phone settings",
    "Tap Passwords and Accounts",
    "Tap AutoFill Passwords",
    "Enable Autofill Passwords",
    "Select Password Manager",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),

              // Top icon — circles behind, autofill icon on top
              SizedBox(
                height: 150,
                width: 150,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: -30,
                      left: -30,
                      right: -30,
                      bottom: -30,
                      child: Image.asset(
                        "assets/images/circles.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                    Image.asset(
                      "assets/images/autofill.png",
                      width: 75,
                      height: 75,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Use Password AutoFill",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  letterSpacing: 0.2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Access all your saved passwords right\nfrom your keyboard instantly",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.subtitle,
                  fontSize: 14,
                  letterSpacing: 0.3,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 36),

              // Steps list
              Expanded(
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _steps.length,
                  itemBuilder: (context, index) => StepItem(
                    number: index + 1,
                    text: _steps[index],
                    isLast: index == _steps.length - 1,
                  ),
                ),
              ),

              PrimaryButton(
                text: "Continue",
                onTap: () { Get.to(LoginScreen());},
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}