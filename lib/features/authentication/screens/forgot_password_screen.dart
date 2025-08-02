import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_ecommerce/features/authentication/screens/sent_email_success_screen.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/widgets/back_arrow_widget.dart';
import '../../../core/widgets/custom_text_form_field/custom_text_form_field.dart';
import '../../../core/widgets/main_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  TextEditingController emailAddressController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24, top: 64),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackArrowWidget(),
            const SizedBox(
              height: 20,
            ),
            Text(
              AppStrings.forgotPassword.tr(),
              style: AppTextStyle.f32W700,
            ),
            const SizedBox(
              height: 32,
            ),
            CustomTextFormField(
              controller: emailAddressController,
              hintText: AppStrings.emailAddress.tr(),
            ),
            SizedBox(
              height: 16.h,
            ),
            MainButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => SentEmailSuccessScreen()),
                );
              },
              title: AppStrings.continueWord.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
