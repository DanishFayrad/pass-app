import 'package:flutter/material.dart';
import '../../../utils/colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final String? imageAsset;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 46,
      margin: const EdgeInsets.only(left: 16, bottom: 11, right: 16),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonBlue,
          foregroundColor: AppColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(1000),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1000),
                color: Colors.white,
                border: Border.all(
                  color: Colors.white,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: imageAsset != null
                    ? Image.asset(
                  imageAsset!,
                  width: 14,
                  height: 14,
                  color: AppColors.buttonBlue,
                  fit: BoxFit.contain,
                )
                    : Icon(
                  icon ?? Icons.add,
                  color: AppColors.buttonBlue,
                  size: 17,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textWhite,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}