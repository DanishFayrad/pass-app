import 'package:flutter/material.dart';
import '../../../constants/AppColors.dart';

class OnboardingIndicator extends StatelessWidget {
  final int activeIndex;

  const OnboardingIndicator({
    super.key,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        4,
            (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index == activeIndex
                ? AppColors.primary
                : AppColors.inactiveDot,
          ),
        ),
      ),
    );
  }
}