import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/AppColors.dart';
import '../widgets/categorycard.dart';
import '../widgets/pro_button.dart';
import 'AppLoginsScreen.dart';

class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Add Item",
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ProButton(),
                ],
              ),

              const SizedBox(height: 30),

              // 2x2 Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    CategoryCard(
                      label: "Login",
                      imagePath: "assets/images/loginlock.png",
                      color: const Color(0xFF1E4CFF),
                      onTap: () => Get.to(() => AppLoginsScreen()),
                    ),
                    CategoryCard(
                      label: "Credit Card",
                      imagePath: "assets/images/creditcard.png",
                      color: const Color(0xFF2ECC9A),
                      onTap: () {},
                    ),
                    CategoryCard(
                      label: "Secure Note",
                      imagePath: "assets/images/securenote.png",
                      color: const Color(0xFF9B59B6),
                      onTap: () {},
                    ),
                    CategoryCard(
                      label: "Identity",
                      imagePath: "assets/images/identity.png",
                      color: const Color(0xFFF39C12),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}