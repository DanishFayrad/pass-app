import 'package:flutter/material.dart';
import '../../../constants/AppColors.dart';

class OnboardingSubtitle extends StatelessWidget {
  final String text;
  final double fontSize;

  const OnboardingSubtitle({
    super.key,
    required this.text,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppColors.subtitle,
        fontSize: fontSize,
      ),
    );
  }
}