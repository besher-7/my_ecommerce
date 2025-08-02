import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ecommerce/core/widgets/main_button.dart';
import 'package:my_ecommerce/features/home/screens/layout_screen.dart';

import '../../../core/constants/app_const.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/widgets/gender_widget/gender_widget.dart';

class TellUsAboutYourselfScreen extends StatefulWidget {
  TellUsAboutYourselfScreen({super.key});

  @override
  State<TellUsAboutYourselfScreen> createState() =>
      _TellUsAboutYourselfScreenState();
}

class _TellUsAboutYourselfScreenState extends State<TellUsAboutYourselfScreen> {
  String selectedGender = 'Men';

  String? selectedAgeRange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: MainButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => LayoutScreen()),
                (route) => false,
              );
            },
            title: 'Finish'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Padding(
        padding: EdgeInsets.only(left: 24.0, right: 24, top: 161),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tell us About yourself' /*AppString*/,
              style: AppTextStyle.f24W700,
            ),
            SizedBox(
              height: 49,
            ),
            Text(
              'Who do you shop for ?' /*AppString*/,
              style: AppTextStyle.f16W450,
            ),
            SizedBox(
              height: 22,
            ),
            GenderWidget(
              onMenTap: (value) {
                selectedGender = value;
              },
              onWomenTap: (value) {
                selectedGender = value;
              },
            ),
            SizedBox(
              height: 56,
            ),
            Text(
              'How Old are you ?' /*AppString*/,
              style: AppTextStyle.f16W450,
            ),
            SizedBox(
              height: 13,
            ),
            DropdownButtonHideUnderline(
              child: DropdownButton2<String>(
                isExpanded: true,
                hint: Text(
                  'Age Range',
                  style: AppTextStyle.f16W450,
                ),
                items: AppConstants.ages
                    .map((String item) => DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                          ),
                        ))
                    .toList(),
                iconStyleData: IconStyleData(
                  icon: SvgPicture.asset(AppImages.arrowDownIcon),
                  iconSize: 14,
                  iconEnabledColor: Colors.yellow,
                  iconDisabledColor: Colors.grey,
                ),
                value: selectedAgeRange,
                onChanged: (String? value) {
                  setState(() {
                    selectedAgeRange = value;
                  });
                },
                buttonStyleData: ButtonStyleData(
                  height: 56,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.backgroundTextField,
                  ),
                  padding: const EdgeInsets.only(left: 16, right: 22),
                ),
                menuItemStyleData: const MenuItemStyleData(
                  height: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
