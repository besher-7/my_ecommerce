import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/bloc/text_form_field_cubit.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/bloc/text_form_field_state.dart';

import '../../constants/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_style.dart';

class CustomTextFormField extends StatelessWidget {
  CustomTextFormField(
      {required this.controller,
      this.hintText = '',
      this.isPassword = false,
      this.isConfirmPassword = false});

  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final bool isConfirmPassword;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextFormFieldCubit, TextFormFieldState>(
      builder: (BuildContext context, TextFormFieldState state) {
        return TextFormField(
          controller: controller,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            /* prefixIcon: Icon(
            Icons.person,
            color: AppColors.primaryColor,
          ),*/
            suffixIcon: (isPassword)
                ? IconButton(
                    onPressed: () {
                      context
                          .read<TextFormFieldCubit>()
                          .changeVisiblePasswordState();
                    },
                    icon: Icon(
                        context.read<TextFormFieldCubit>().isVisiblePassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                  )
                : (isConfirmPassword)
                    ? IconButton(
                        onPressed: () {
                          context
                              .read<TextFormFieldCubit>()
                              .changeVisibleConfirmPasswordState();
                        },
                        icon: Icon(context
                                .read<TextFormFieldCubit>()
                                .isVisibleConfirmPassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                      )
                    : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: BorderSide.none,
            ),
            fillColor: AppColors.backgroundTextField,
            filled: true,
            hintText: hintText,
            hintStyle:
                AppTextStyle.f16W400.copyWith(color: AppColors.hintTextColor),
          ),
          obscureText: (isPassword)
              ? context.read<TextFormFieldCubit>().isVisiblePassword
              : (isConfirmPassword)
                  ? context.read<TextFormFieldCubit>().isVisibleConfirmPassword
                  : false,
          // obscuringCharacter: '!',
        );
      },
    );
  }
}
