import 'package:flutter/material.dart';
import '../../../constants/AppColors.dart';

class OnboardingTitle extends StatelessWidget {
  final String text;
  final double fontSize;

  const OnboardingTitle({
    super.key,
    required this.text,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppColors.primary,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}