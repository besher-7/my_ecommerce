import 'package:flutter/material.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';

import '../../../core/theme/app_colors.dart';

class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          title: Text(
            'Grid View Example',
          ),
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: (1 == 2) ? 4 : 3, // count of columns
            crossAxisSpacing: 10, //  spacing between columns
            mainAxisSpacing: 10, // spacing between rows
          ),
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                ///Navigate Page(index);
                print(index);
              },
              child: Container(
                color: Colors.indigo,
                child: Center(
                  child: Text(
                    "item ${index + 1}",
                    style: AppTextStyle.f16W500.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          },
          padding: EdgeInsets.all(10),
          itemCount: 11,
        ));
  }
}
