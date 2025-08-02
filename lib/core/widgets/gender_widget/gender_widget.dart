import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_style.dart';
import 'bloc/gender_cubit.dart';
import 'bloc/gender_state.dart';

class GenderWidget extends StatelessWidget {
  GenderWidget({required this.onMenTap, required this.onWomenTap});
  final Function(String value) onMenTap;
  final Function(String value) onWomenTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenderCubit, ChangeGenderState>(
      builder: (context, state) {
        return Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.read<GenderCubit>().changeGender(newGender: 'Male');
                  onMenTap('Male');
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: state.gender == 'Male'
                        ? AppColors.primaryColor
                        : AppColors.backgroundTextField,
                  ),
                  child: Text(
                    'Men',
                    style: AppTextStyle.f16W450.copyWith(
                        color: state.gender == 'Male'
                            ? Colors.white
                            : Colors.black),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 20,
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.read<GenderCubit>().changeGender(newGender: 'Female');
                  onWomenTap('Women');
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: state.gender == 'Female'
                        ? AppColors.primaryColor
                        : AppColors.backgroundTextField,
                  ),
                  child: Text(
                    'Women',
                    style: AppTextStyle.f16W450.copyWith(
                        color: state.gender == 'Female'
                            ? Colors.white
                            : Colors.black),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
