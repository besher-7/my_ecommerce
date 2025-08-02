import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';
import 'package:my_ecommerce/core/widgets/back_arrow_widget.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/custom_text_form_field.dart';
import 'package:my_ecommerce/core/widgets/main_button.dart';
import 'package:my_ecommerce/features/authentication/screens/forgot_password_screen.dart';
import 'package:my_ecommerce/features/authentication/screens/tell_us_about_yourself_screen.dart';

import '../../../core/constants/app_const.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/gender_widget/gender_widget.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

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
              AppStrings.createAccount.tr(),
              style: AppTextStyle.f32W700,
            ),
            const SizedBox(
              height: 32,
            ),
            CustomTextFormField(
              controller: fullNameController,
              hintText: AppStrings.fullName.tr(),
            ),
            const SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              controller: emailController,
              hintText: AppStrings.emailAddress.tr(),
            ),
            const SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              controller: passwordController,
              hintText: AppStrings.password.tr(),
              isPassword: true,
            ),
            const SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              controller: confirmPasswordController,
              hintText: AppStrings.confirmPassword.tr(),
              isConfirmPassword: true,
            ),
            const SizedBox(
              height: 16,
            ),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is RegisterSuccessState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Successfully Register ${state.registerModel.user?.name}'),
                      backgroundColor: Colors.green,
                    ),
                  );

                  ///id should be token (Save Token)
                  box.write(
                      AppConstants.tokenLoggedIn, state.registerModel.user?.id);

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => TellUsAboutYourselfScreen()),
                  );
                }
                if (state is RegisterErrorState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorMsg),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is RegisterLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  return MainButton(
                    onPressed: () {
                      context.read<AuthCubit>().register(
                            fullNameController.text,
                            emailController.text,
                            passwordController.text,
                            confirmPasswordController.text,
                          );
                    },
                    title: AppStrings.signUp.tr(),
                  );
                }
              },
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Text(
                  AppStrings.forgotPassword.tr(),
                  style: AppTextStyle.f12W400,
                ),
                TextButton(
                  onPressed: () {
                    //Ctrl + Shift + F
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => ForgotPasswordScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    AppStrings.reset.tr(),
                    style: AppTextStyle.f12W700.copyWith(color: Colors.black),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
