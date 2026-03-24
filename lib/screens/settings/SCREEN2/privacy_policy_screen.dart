import 'package:flutter/material.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.transparent,
              child: Stack(
                children: [
                  CustomAppBar(
                    onBackPressed: () => Navigator.pop(context),
                    rightButtonText: 'Pro',
                    centerTitle: true,
                  ),
                  const Positioned.fill(
                    top: 8,
                    right: 35,
                    child: Center(
                      child: Text(
                        'Privacy Policy',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const CustomDivider(),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: const Color(0x0AFFFFFF),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.buttonBlue.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.privacy_tip_rounded,
                              color: AppColors.buttonBlue,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'DEV ARTIST',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Tech Academy & Software Agency',
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 30),
                      decoration: BoxDecoration(
                        color: AppColors.buttonBlue.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.buttonBlue.withOpacity(0.2),
                        ),
                      ),
                      child: const Text(
                        'Your privacy is important to us. This policy explains how we collect, use, and protect your information when you use our services.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),

                    _buildSection(
                      'Information We Collect',
                      'We collect information you provide directly, such as when you create an account or contact us. This may include your name, email address, and any other information you choose to share.',
                      Icons.info_outline_rounded,
                    ),

                    const SizedBox(height: 18),

                    _buildSection(
                      'How We Use Information',
                      'We use your information to provide and improve our services, communicate with you, and ensure the security of our platform.',
                      Icons.security_rounded,
                    ),

                    const SizedBox(height: 18),

                    _buildSection(
                      'Data Protection',
                      'We implement industry-standard security measures to protect your data. However, no method of transmission over the internet is 100% secure.',
                      Icons.shield_outlined,
                    ),

                    const SizedBox(height: 18),

                    _buildSection(
                      'Third Party Services',
                      'We do not sell or share your personal information with third parties except as necessary to provide our services or as required by law.',
                      Icons.people_outline_rounded,
                    ),

                    const SizedBox(height: 18),

                    _buildSection(
                      'Your Rights',
                      'You have the right to access, correct, or delete your personal information. Contact us to exercise these rights.',
                      Icons.gavel_rounded,
                    ),

                    const SizedBox(height: 30),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D0F1B),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contact Us',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Email
                          _buildContactRow(Icons.email_outlined, AppColors.buttonBlue, 'infodevartist.com'),
                          const SizedBox(height: 12),

                          // Phone
                          _buildContactRow(Icons.phone_in_talk, Colors.green, '+92 320 3000555'),
                          const SizedBox(height: 12),

                          // Location
                          _buildContactRow(Icons.location_on_outlined, Colors.orange,
                              'Adam plaza second floor Samanabad Faisalabad', isLocation: true),
                          const SizedBox(height: 12),

                          // Website
                          _buildContactRow(Icons.language_outlined, Colors.purple, 'www.thedevartist.com'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: AppColors.buttonBlue,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 28),
          child: Text(
            content,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactRow(IconData icon, Color color, String text, {bool isLocation = false}) {
    return Row(
      crossAxisAlignment: isLocation ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}