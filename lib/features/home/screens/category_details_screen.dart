import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';

import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/back_arrow_widget.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';
import '../models/get_categories_response_model.dart';

class CategoryDetailsScreen extends StatefulWidget {
  const CategoryDetailsScreen({super.key});

  @override
  State<CategoryDetailsScreen> createState() => _CategoryDetailsScreenState();
}

class _CategoryDetailsScreenState extends State<CategoryDetailsScreen> {
  @override
  void initState() {
    context.read<HomeCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24, top: 64),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is GetCategoriesLoading) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is GetCategoriesSuccess) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BackArrowWidget(),
                  SizedBox(
                    height: 16,
                  ),
                  Text(
                    'Hoodies (${state.getCategoriesResponseModel.total})',
                    style: AppTextStyle.f16W700,
                  ),
                  SizedBox(
                    height: 23,
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // count of columns
                          crossAxisSpacing: 20, //  spacing between columns
                          mainAxisSpacing: 20, // spacing between rows
                          childAspectRatio: 9 / 16),
                      itemBuilder: (BuildContext context, int index) {
                        Product product =
                            state.getCategoriesResponseModel.products[index];
                        return GestureDetector(
                          onTap: () {
                            ///Navigate Page(index);
                            print(index);
                          },
                          child: Container(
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
                          ),
                        );
                      },
                      itemCount: state.getCategoriesResponseModel.limit,
                    ),
                  )
                ],
              );
            } else {
              ///Error State
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
