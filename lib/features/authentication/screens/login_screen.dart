import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/custom_text_form_field.dart';
import 'package:my_ecommerce/core/widgets/main_button.dart';
import 'package:my_ecommerce/features/authentication/bloc/auth_cubit.dart';
import 'package:my_ecommerce/features/authentication/bloc/auth_state.dart';
import 'package:my_ecommerce/features/authentication/screens/sign_up_screen.dart';
import 'package:my_ecommerce/main.dart';

import '../../../core/constants/app_const.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../home/screens/layout_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24, top: 124),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.signIn.tr(),
              style: AppTextStyle.f32W700,
            ),
            const SizedBox(
              height: 32,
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
            BlocConsumer<AuthCubit, AuthState>(
              builder: (BuildContext context, AuthState state) {
                if (state is LoginLoadingState) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return MainButton(
                      onPressed: () {
                        context.read<AuthCubit>().login(
                            emailController.text, passwordController.text);
                      },
                      title: AppStrings.signIn.tr());
                }
              },
              listener: (BuildContext context, AuthState state) {
                if (state is LoginSuccessState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text('Successfully Login ${state.loginModel.mess}'),
                      backgroundColor: Colors.green,
                    ),
                  );

                  box.write(
                      AppConstants.tokenLoggedIn, state.loginModel.accessToken);

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => LayoutScreen()),
                  );
                }
                if (state is LoginErrorState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorMsg),
                      backgroundColor: Colors.red,
                    ),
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
                  AppStrings.dontHaveAnAccount.tr(),
                  style: AppTextStyle.f12W400,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SignUpScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    AppStrings.createOne.tr(),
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
