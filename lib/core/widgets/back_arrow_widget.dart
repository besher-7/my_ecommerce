import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_images.dart';
import '../theme/app_colors.dart';

class BackArrowWidget extends StatelessWidget {
  const BackArrowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.backgroundTextField,
        child: SvgPicture.asset(
          AppImages.arrowBackIcon,
        ),
      ),
    );
  }
}
