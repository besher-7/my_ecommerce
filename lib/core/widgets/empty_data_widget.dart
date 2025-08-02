import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme/app_text_style.dart';
import 'bottom_navigation_bar/bloc/bottom_navigation_bar_cubit.dart';
import 'main_button.dart';

class EmptyDataWidget extends StatelessWidget {
  EmptyDataWidget({super.key, required this.image, required this.text});

  final String image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(image),
          ),
          SizedBox(
            height: 24,
          ),
          Text(
            text,
            style: AppTextStyle.f24W450,
          ),
          SizedBox(
            height: 24,
          ),
          MainButton(
            onPressed: () {
              context
                  .read<BottomNavigationBarCubit>()
                  .changePageIndex(newPageIndex: 0);
            },
            title: 'Explore Categories',
            width: MediaQuery.of(context).size.width / 2,
          ),
        ],
      ),
    );
  }
}
