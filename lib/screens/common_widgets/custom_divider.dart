import 'package:flutter/material.dart';
import '../../../utils/colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 430,
      height: 0,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0x332A45FF),
            width: 1,
          ),
        ),
      ),
    );
  }
}