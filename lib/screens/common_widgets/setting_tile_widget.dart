import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class SettingTileWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? iconColor;
  final String? imagePath;
  final double? imageWidth;
  final double? imageHeight;

  const SettingTileWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.textColor,
    this.iconColor,
    this.imagePath,
    this.imageWidth,
    this.imageHeight,
  });

  String _getImagePathForTitle(String title) {
    if (imagePath != null) {
      return imagePath!;
    }

    switch (title) {
      case 'Help & Support':
        return 'assets/images/help.png';
      case 'About Developer':
        return 'assets/images/about.png';
      case 'Rate Us':
        return 'assets/images/rate.png';
      case 'Privacy Policy':
        return 'assets/images/privacy.png';
      case 'Terms & Condition':
        return 'assets/images/term.png';
      case 'Share App':
        return 'assets/images/share.png';
      default:
        return 'assets/images/help.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      visualDensity: const VisualDensity(vertical: -4),
      minLeadingWidth: 0,
      leading: SizedBox(
        width: imageWidth ?? 16,
        height: imageHeight ?? 16,
        child: Center(
          child: Image.asset(
            _getImagePathForTitle(title),
            width: imageWidth ?? 16,
            height: imageHeight ?? 16,
            color: iconColor?.withOpacity(1.0),
            colorBlendMode: BlendMode.srcIn,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.image_not_supported,
                color: (iconColor ?? Colors.white).withOpacity(0.9),
                size: 20,
              );
            },
          ),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: (iconColor ?? Colors.white).withOpacity(0.9),
        size: 16,
      ),
      onTap: onTap,
    );
  }
}