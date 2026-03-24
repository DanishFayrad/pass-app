import 'package:flutter/material.dart';
import '../../../utils/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onBackPressed;
  final VoidCallback? onRightButtonPressed;
  final String? rightButtonText;
  final bool centerTitle;

  const CustomAppBar({
    super.key,
    this.title,
    this.onBackPressed,
    this.onRightButtonPressed,
    this.rightButtonText,
    this.centerTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 8,
        left: 0,
        right: 20,
      ),
      height: 72,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (onBackPressed != null)
            IconButton(
              onPressed: onBackPressed,
              icon: const Icon(
                Icons.arrow_back,
                size: 24,
                color: Colors.white,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            )
          else
            const SizedBox(width: 24),

          if (title != null)
            Expanded(
              child: centerTitle
                  ? Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 35),
                  child: Text(
                    title!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textWhite,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              )
                  : Padding(
                padding: const EdgeInsets.only(left: 0),
                child: Text(
                  title!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textWhite,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            )
          else
            const SizedBox(width: 0),

          GestureDetector(
            onTap: onRightButtonPressed ?? () {},
            child: Container(
              width: 68,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.buttonBlue,
                border: Border.all(
                  color: AppColors.buttonBlue.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/pro.png',
                      width: 14,
                      height: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rightButtonText ?? 'Pro',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}