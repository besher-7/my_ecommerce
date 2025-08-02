import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/back_arrow_widget.dart';
import '../models/get_categories_response_model.dart';

class ShopByCategoriesScreen extends StatelessWidget {
  ShopByCategoriesScreen({required this.products});

  List<Product> products;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24, top: 64),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackArrowWidget(),
            SizedBox(
              height: 16,
            ),
            Text(
              'Shop by Categories',
              style: AppTextStyle.f24W700,
            ),
            SizedBox(
              height: 14,
            ),
            Expanded(
              child: ListView.separated(
                itemCount: products.length,
                padding: EdgeInsets.only(bottom: 10),
                physics: BouncingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: EdgeInsets.all(12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundTextField,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: CachedNetworkImageProvider(
                                  products[index].images[0]),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                products[index].title ?? '',
                                style: AppTextStyle.f16W450,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${products[index].price.toString()} \$',
                                    style: AppTextStyle.f12W450
                                        .copyWith(color: Colors.grey),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'Stock: ${products[index].stock.toString()}',
                                    style: AppTextStyle.f12W450
                                        .copyWith(color: Colors.grey),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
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
                    height: 8,
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
