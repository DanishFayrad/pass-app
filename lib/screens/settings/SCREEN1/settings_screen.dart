import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../../../providers/settings_provider.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';
import '../../common_widgets/custom_bottom_navbar.dart';
import '../../common_widgets/setting_tile_widget.dart';
import '../../favorites/SCREEN1/favorites_screen.dart';
import '../SCREEN2/help_support_screen.dart';
import '../SCREEN2/about_developer_screen.dart';
import '../SCREEN2/rate_us_screen.dart';
import '../SCREEN2/privacy_policy_screen.dart';
import '../SCREEN2/terms_condition_screen.dart';
import '../SCREEN2/share_app_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Consumer<SettingsProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                CustomAppBar(
                  title: 'Setting',
                  onBackPressed: null,
                  rightButtonText: 'Pro',
                  centerTitle: false,
                ),
                const CustomDivider(),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(left: 20, right:12, top: 14, bottom: 12),
                  margin: const EdgeInsets.only(bottom: 15, left: 16, right: 14, top: 30),

                  decoration: BoxDecoration(
                    color: const Color(0xFF0D0F1B),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withOpacity(0.1),)
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Password Safety',
                              style: TextStyle(
                                color: Color(0xFFF3FCFF),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            const Text(
                              'Made Simple',
                              style: TextStyle(
                                color: Color(0xFFF3FCFF),
                                fontSize: 18,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.buttonBlue,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: AppColors.buttonBlue.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    'assets/images/pro.png',
                                    width: 13,
                                    height: 13,
                                    color: Colors.white,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(Icons.star, color: Colors.white, size: 16);
                                    },
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Pro',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        child: Center(
                          child: Image.asset(
                            'assets/images/safety.png',
                            width: 120,
                            height: 120,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.security,
                                color: AppColors.buttonBlue,
                                size: 50,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                      itemCount: provider.settingsItems.length,
                      itemBuilder: (context, index) {
                        final item = provider.settingsItems[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: const Color(0x0AFFFFFF),
                            borderRadius: BorderRadius.circular(120),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SettingTileWidget(
                            title: item.title,
                            textColor: const Color(0xFFF3FCFF),
                            iconColor: const Color(0xFFF3FCFF),
                            onTap: () {
                              _navigateToScreen(context, item.title);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Container(
                  margin: const EdgeInsets.only(top: 8),
                  child: CustomBottomNavBar(
                    initialIndex: 3,
                    onItemSelected: (index) {
                      if (index == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FavoritesScreen(),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, String title) {
    switch (title) {
      case 'Help & Support':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const HelpSupportScreen(),
          ),
        );
        break;
      case 'About Developer':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AboutDeveloperScreen(),
          ),
        );
        break;
      case 'Rate Us':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const RateUsScreen(),
          ),
        );
        break;
      case 'Privacy Policy':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PrivacyPolicyScreen(),
          ),
        );
        break;
      case 'Terms & Condition':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TermsConditionScreen(),
          ),
        );
        break;
      case 'Share App':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ShareAppScreen(),
          ),
        );
        break;
    }
  }
}