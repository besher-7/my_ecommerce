import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_style.dart';

class MainButton extends StatelessWidget {
  MainButton(
      {required this.onPressed,
      required this.title,
      this.width = double.infinity});
  final Function onPressed;
  final String title;
  final double width;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        onPressed();
      },
      color: AppColors.primaryColor,
      minWidth: width,
      height: 49,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      child: Text(
        title,
        style: AppTextStyle.f16W500.copyWith(color: Colors.white),
      ),
    );
  }
}
