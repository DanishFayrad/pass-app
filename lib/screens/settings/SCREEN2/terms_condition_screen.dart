import 'package:flutter/material.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';

class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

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
                        'Terms & Condition',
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
                      margin: const EdgeInsets.only(bottom: 24),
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
                              Icons.description_rounded,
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
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 30),
                      decoration: BoxDecoration(
                        color: AppColors.buttonBlue.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.buttonBlue.withOpacity(0.2),
                        ),
                      ),
                      child: const Text(
                        'Please read these terms and conditions carefully before using our services. By accessing or using our app, you agree to be bound by these terms.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),

                    _buildTermsSection(
                      'Acceptance of Terms',
                      'By accessing or using our app, you agree to be bound by these Terms. If you do not agree to these Terms, please do not use the app. We reserve the right to modify these terms at any time.',
                      Icons.how_to_reg_rounded,
                    ),

                    const SizedBox(height: 20),

                    _buildTermsSection(
                      'User Accounts',
                      'You are responsible for maintaining the confidentiality of your account and password. You agree to accept responsibility for all activities that occur under your account. You must be at least 13 years old to use our services.',
                      Icons.account_circle_rounded,
                    ),

                    const SizedBox(height: 20),

                    _buildTermsSection(
                      'User Content',
                      'You retain all rights to any content you submit, post, or display on or through the app. By submitting content, you grant us a non-exclusive license to use it. You represent that you own all rights to your content.',
                      Icons.article_rounded,
                    ),

                    const SizedBox(height: 20),

                    _buildTermsSection(
                      'Prohibited Conduct',
                      'You agree not to: violate any laws, infringe on intellectual property rights, transmit harmful code, interfere with the app\'s operation, collect user information without consent, or engage in any activity that disrupts our services.',
                      Icons.block_rounded,
                    ),

                    const SizedBox(height: 20),

                    _buildTermsSection(
                      'Termination',
                      'We may terminate or suspend your account immediately, without prior notice, for conduct that we believe violates these Terms or is harmful to other users. You may terminate your account at any time.',
                      Icons.power_settings_new_rounded,
                    ),

                    const SizedBox(height: 20),

                    _buildTermsSection(
                      'Limitation of Liability',
                      'To the maximum extent permitted by law, we shall not be liable for any indirect, incidental, special, consequential, or punitive damages. Our total liability shall not exceed the amount you paid for our services.',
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

  Widget _buildTermsSection(String title, String content, IconData icon) {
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
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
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