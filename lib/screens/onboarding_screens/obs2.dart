import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:password_manager/screens/onboarding_screens/obs3.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/continue_button.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_image.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_indicator.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_subtitle.dart';
import 'package:password_manager/screens/onboarding_screens/widgets/onboarding_title.dart';

import '../../constants/AppColors.dart';
class Obs2Screen extends StatelessWidget {
  const Obs2Screen({super.key});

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

                const OnboardingImage(
                  imagePath: "assets/images/obs2.png",
                ),

                Column(
                  children: [

                    const OnboardingTitle(
                      text: "Generate Strong Password",
                      fontSize: 20,
                    ),

                    const SizedBox(height: 8),

                    const OnboardingSubtitle(
                      text: "Encrypted data for maximum security",
                    ),

                    const SizedBox(height: 20),

                    const OnboardingIndicator(
                      activeIndex: 1,
                    ),

                    const SizedBox(height: 30),

                    ContinueButton(
                      onTap: () { Get.to(Obs3Screen());},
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