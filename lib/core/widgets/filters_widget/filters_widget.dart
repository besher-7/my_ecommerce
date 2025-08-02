import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_const.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_style.dart';
import 'bloc/filters_cubit.dart';
import 'bloc/filters_state.dart';

class FiltersWidget extends StatelessWidget {
  FiltersWidget({required this.myFilters, required this.onSelect});

  List<String> myFilters;
  Function(String value) onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              context
                  .read<FiltersCubit>()
                  .changeFilterIndex(newFilterIndex: index);
              onSelect(myFilters[index]);
            },
            child: BlocBuilder<FiltersCubit, FiltersIndexState>(
              builder: (context, state) {
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: state.filterIndex == index
                        ? AppColors.primaryColor
                        : AppColors.backgroundTextField,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  child: Text(
                    myFilters[index],
                    style: AppTextStyle.f12W450.copyWith(
                        color: state.filterIndex == index
                            ? Colors.white
                            : Colors.black),
                  ),
                );
              },
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(
            width: 13,
          );
        },
        itemCount: myFilters.length,
      ),
    );
  }
}
