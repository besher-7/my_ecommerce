import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_ecommerce/core/theme/app_colors.dart';
import 'package:my_ecommerce/features/home/screens/shop_by_categories_screen.dart';

import '../../../core/constants/app_const.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_style.dart';
import '../../splash/splash_screen.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';
import '../models/get_categories_response_model.dart';
import '../widgets/header_section_widget.dart';
import 'category_details_screen.dart';
import 'grid_view_example.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedGender = 'Men';

  @override
  void initState() {
    context.read<HomeCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24, top: 32),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.red,
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    hint: Text(
                      'Men',
                      style: AppTextStyle.f12W700,
                    ),
                    items: AppConstants.gender
                        .map((String item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: AppTextStyle.f12W700,
                              ),
                            ))
                        .toList(),
                    iconStyleData: IconStyleData(
                      icon: SvgPicture.asset(AppImages.arrowDownIcon),
                    ),
                    value: selectedGender,
                    alignment: Alignment.center,
                    onChanged: (String? value) {
                      setState(() {
                        selectedGender = value!;
                      });
                      //TODO Link new API
                      context.read<HomeCubit>().getCategories();
                    },
                    buttonStyleData: ButtonStyleData(
                      height: 40,
                      width: 76,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.backgroundTextField,
                      ),
                      padding: const EdgeInsets.only(right: 10),
                    ),
                    menuItemStyleData: const MenuItemStyleData(
                      height: 40,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => GridViewExample()),
                    );
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    child: SvgPicture.asset(
                      AppImages.heartIcon,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 24,
            ),
            TextFormField(
              decoration: InputDecoration(
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 55,
                    minHeight: 16,
                  ),
                  prefixIcon: SizedBox(
                    child: SvgPicture.asset(
                      AppImages.searchIcon,
                    ),
                  ),
                  hintText: 'Search',
                  hintStyle: AppTextStyle.f12W450,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppColors.backgroundTextField),
              onFieldSubmitted: (value) {
                //TODO Link new API
                context.read<HomeCubit>().getCategories();
              },
            ),
            SizedBox(
              height: 24,
            ),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is GetCategoriesLoading) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is GetCategoriesSuccess) {
                  return Column(
                    children: [
                      HeaderSectionWidget(
                        onPress: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => ShopByCategoriesScreen(
                                products:
                                    state.getCategoriesResponseModel.products,
                              ),
                            ),
                          );
                        },
                        mainWordText: AppStrings.categories.tr(),
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            Product product = state
                                .getCategoriesResponseModel.products[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          CategoryDetailsScreen()),
                                );
                              },
                              child: Column(
                                children: [
                                  /* CircleAvatar(
                              backgroundColor: Colors.red,
                              radius: 22,
                                                        ),*/
                                  Container(
                                    height: 56,
                                    width: 56,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: CachedNetworkImageProvider(
                                          product.images[0],
                                        ),
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    product.category ?? '',
                                    style: AppTextStyle.f12W450,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    product.price.toString() ?? '',
                                    style: AppTextStyle.f12W450
                                        .copyWith(color: Colors.grey),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(
                              width: 12,
                            );
                          },
                          itemCount:
                              state.getCategoriesResponseModel.products.length,
                        ),
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      HeaderSectionWidget(
                          mainWordText: AppStrings.topSelling.tr(),
                          onPress: () {}),
                      SizedBox(
                        height: 16,
                      ),
                      SizedBox(
                        height: 302,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            Product product = state
                                .getCategoriesResponseModel.products[index];
                            return Container(
                              padding: EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: AppColors.backgroundTextField,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    // alignment: Alignment.topRight,
                                    children: [
                                      CachedNetworkImage(
                                        imageUrl: product.images[0],
                                        placeholder: (context, url) => Center(
                                            child: CircularProgressIndicator()),
                                        errorWidget: (context, url, error) =>
                                            Icon(Icons.error),
                                        width: 160,
                                        height: 220,
                                      ),
                                      Positioned(
                                        right: 8,
                                        top: 5,
                                        child: IconButton(
                                          icon: SvgPicture.asset(
                                              AppImages.heartIcon),
                                          onPressed: () {},
                                          padding: EdgeInsets.all(4),
                                          constraints: BoxConstraints(),
                                          style: const ButtonStyle(
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap, // the '2023' part
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 150,
                                          child: Text(
                                            product.title.toString(),
                                            style: AppTextStyle.f12W450,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          '\$ ${product.price}',
                                          style: AppTextStyle.f12W700,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(
                              width: 12,
                            );
                          },
                          itemCount:
                              state.getCategoriesResponseModel.products.length,
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      HeaderSectionWidget(
                        mainWordText: 'New In',
                        onPress: () {},
                        mainWordColor: AppColors.primaryColor,
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      SizedBox(
                        height: 302,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            Product product = state
                                .getCategoriesResponseModel.products[index];
                            return Container(
                              padding: EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: AppColors.backgroundTextField,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    // alignment: Alignment.topRight,
                                    children: [
                                      CachedNetworkImage(
                                        imageUrl: product.images[0],
                                        placeholder: (context, url) => Center(
                                            child: CircularProgressIndicator()),
                                        errorWidget: (context, url, error) =>
                                            Icon(Icons.error),
                                        width: 160,
                                        height: 220,
                                      ),
                                      Positioned(
                                        right: 8,
                                        top: 5,
                                        child: IconButton(
                                          icon: SvgPicture.asset(
                                              AppImages.heartIcon),
                                          onPressed: () {},
                                          padding: EdgeInsets.all(4),
                                          constraints: BoxConstraints(),
                                          style: const ButtonStyle(
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap, // the '2023' part
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 150,
                                          child: Text(
                                            product.title.toString(),
                                            style: AppTextStyle.f12W450,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          '\$ ${product.price}',
                                          style: AppTextStyle.f12W700,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(
                              width: 12,
                            );
                          },
                          itemCount:
                              state.getCategoriesResponseModel.products.length,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Container(
                    color: Colors.red,
                  );
                }
              },
            ),
            /*MaterialButton(
              onPressed: () {
                box.remove(AppConstants.tokenLoggedIn);
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => SplashScreen()),
                );
              },
              color: Colors.grey,
              child: Text('Logout'),
            )*/
          ],
        ),
      ),
    );
  }
}
