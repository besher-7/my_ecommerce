import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_style.dart';

class HeaderSectionWidget extends StatelessWidget {
  HeaderSectionWidget(
      {this.mainWordColor = Colors.black,
      required this.mainWordText,
      required this.onPress});

  final Color? mainWordColor;
  final String mainWordText;
  final Function onPress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          mainWordText,
          style: AppTextStyle.f16W700.copyWith(color: mainWordColor),
        ),
        Spacer(),
        TextButton(
          child: Text(
            'See All',
            style: AppTextStyle.f16W450.copyWith(
              color: Colors.black,
            ),
          ),
          onPressed: () {
            onPress();
          },
        ),
      ],
    );
  }
}
