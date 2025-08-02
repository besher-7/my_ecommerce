import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ecommerce/core/constants/app_const.dart';
import 'package:my_ecommerce/core/theme/app_colors.dart';
import 'package:my_ecommerce/core/widgets/empty_data_widget.dart';
import 'package:my_ecommerce/core/widgets/filters_widget/bloc/filters_cubit.dart';

import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/widgets/filters_widget/filters_widget.dart';
import '../bloc/orders_cubit.dart';
import '../bloc/orders_state.dart';

class OrderScreen extends StatefulWidget {
  OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  void initState() {
    context.read<OrdersCubit>().getOrders('');
    context.read<FiltersCubit>().changeFilterIndex(newFilterIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 71, right: 24, left: 24),
      child: Column(
        children: [
          Text(
            "Orders",
            style: AppTextStyle.f16W700,
          ),
          SizedBox(
            height: 40,
          ),
          FiltersWidget(
            myFilters: AppConstants.orderStatus,
            onSelect: (value) {
              context.read<OrdersCubit>().getOrders(value);
              print(value);
            },
          ),
          SizedBox(
            height: 24,
          ),
          Expanded(
            child: BlocBuilder<OrdersCubit, OrdersState>(
              builder: (context, state) {
                if (state is GetOrdersLoadingState) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is GetOrdersSuccessState) {
                  if (state.getCategoriesResponseModel.quotes.isEmpty) {
                    return EmptyDataWidget(
                        image: AppImages.cartPic, text: 'No Orders Yet');
                  } else {
                    return ListView.separated(
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.backgroundTextField,
                          ),
                          padding: const EdgeInsets.only(
                            top: 16,
                            bottom: 16,
                            left: 20,
                            right: 9,
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                AppImages.selectedOrderIcon,
                                color: Colors.black,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Order  #456${state.getCategoriesResponseModel.quotes[index].id}',
                                    style: AppTextStyle.f16W500,
                                  ),
                                  SizedBox(
                                    height: 2,
                                  ),
                                  Text(
                                    '${state.getCategoriesResponseModel.quotes[index].id} items',
                                    style: AppTextStyle.f12W450.copyWith(
                                      color: AppColors.hintTextColor,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              SvgPicture.asset(
                                AppImages.arrowBackIcon,
                                color: Colors.black,
                                height: 24,
                                width: 24,
                              ),
                            ],
                          ),

                          /*ListTile(
                leading: SvgPicture.asset(
                  AppImages.unselectedOrderIcon,
                  color: Colors.black,
                ),
                title: Text('Order  #456765'),
                subtitle: Text('4 items'),
                // selectedColor: Colors.red,
                // selectedTileColor: Colors.red,
                trailing: SvgPicture.asset(
                  AppImages.arrowBackIcon,
                  color: Colors.black,
                ),
              ),*/
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(
                          height: 12,
                        );
                      },
                      itemCount: state.getCategoriesResponseModel.quotes.length,
                    );
                  }
                } else {
                  //TODO Error widget
                  return SizedBox();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
