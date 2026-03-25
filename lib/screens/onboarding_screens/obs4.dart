import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/continue_button.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_indicator.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_subtitle.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_title.dart';
import 'package:password_manager/screens/sign_up_screen.dart';
import '../../constants/AppColors.dart';

class Obs4Screen extends StatelessWidget {
  const Obs4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 30,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                const SizedBox(),

                /// Image Section with Watermark
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      /// Watermark Lock Background
                      Opacity(
                        opacity: 0.15,
                        child: Image.asset(
                          "assets/images/watermark.png",
                          width: 300,
                          fit: BoxFit.contain,
                        ),
                      ),

                      /// Main Icon
                      Image.asset(
                        "assets/images/iCON.png",
                        width: 157,
                        height: 157,
                        fit: BoxFit.contain,
                      ),

                    ],
                  ),
                ),

                /// Bottom Section
                Column(
                  children: [

                    const OnboardingTitle(
                      text: "Help Us Grow",
                      fontSize: 20,
                    ),

                    const SizedBox(height: 8),

                    const OnboardingSubtitle(
                      text: "Grow stronger together with your feedback",
                    ),

                    const SizedBox(height: 20),

                    const OnboardingIndicator(
                      activeIndex: 3,
                    ),

                    const SizedBox(height: 30),

                    ContinueButton(
                      onTap: () { Get.to(() => const SignupScreen()); },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}