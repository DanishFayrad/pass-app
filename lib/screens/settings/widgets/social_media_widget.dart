import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // ✅ Import this
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/colors.dart';
import '../../../models/settings_model.dart';

class SocialMediaWidget extends StatelessWidget {
  final ContactInfo info;

  const SocialMediaWidget({
    super.key,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> socialItems = [
      if (info.facebook != null)
        {'icon': FontAwesomeIcons.facebookF, 'label': 'Facebook', 'url': info.facebook!, 'color': const Color(0xFF1877F2)},
      if (info.instagram != null)
        {'icon': FontAwesomeIcons.instagram, 'label': 'Instagram', 'url': info.instagram!, 'color': const Color(0xFFE4405F)},
      if (info.linkedin != null)
        {'icon': FontAwesomeIcons.linkedinIn, 'label': 'LinkedIn', 'url': info.linkedin!, 'color': const Color(0xFF0A66C2)},
      if (info.twitter != null)
        {'icon': FontAwesomeIcons.twitter, 'label': 'Twitter', 'url': info.twitter!, 'color': const Color(0xFF1DA1F2)},
    ];

    if (socialItems.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Follow Us',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: socialItems.map((item) {
              return _buildSocialIcon(
                icon: item['icon'],
                label: item['label'],
                color: item['color'],
                url: item['url'],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon({
    required IconData icon,
    required String label,
    required Color color,
    required String url,
  }) {
    return GestureDetector(
      onTap: () => _launchUrl(url),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}