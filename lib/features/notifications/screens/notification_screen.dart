import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ecommerce/core/theme/app_text_style.dart';
import 'package:my_ecommerce/core/widgets/empty_data_widget.dart';
import 'package:my_ecommerce/core/widgets/main_button.dart';

import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_cubit.dart';
import '../bloc/notifications_cubit.dart';
import '../bloc/notifications_state.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    context.read<NotificationsCubit>().getNotifications();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 71, right: 24, left: 24),
      child: Column(
        children: [
          Text(
            AppStrings.notifications.tr(),
            style: AppTextStyle.f16W700,
          ),
          SizedBox(
            height: 40,
          ),
          Expanded(
            child: BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                if (state is GetNotificationsLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is GetNotificationsSuccess) {
                  if (state.getCategoriesResponseModel.quotes.isEmpty) {
                    return EmptyDataWidget(
                        image: AppImages.bellPic, text: 'No Notifications Yet');
                  } else {
                    return ListView.separated(
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.backgroundTextField,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 16),
                          child: Row(
                            children: [
                              Stack(
                                children: [
                                  SvgPicture.asset(
                                    AppImages.selectedNotificationIcon,
                                    color: Colors.black,
                                  ),
                                  Visibility(
                                    visible: (index <
                                        5) /*state.getCategoriesResponseModel.quotes[index].seen*/,
                                    child: Positioned(
                                      top: 0,
                                      right: 2,
                                      child: Container(
                                        height: 8,
                                        width: 8,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.red),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                width: 29,
                              ),
                              Expanded(
                                child: Text(
                                  (state.getCategoriesResponseModel
                                              .quotes[index].quote ??
                                          '') +
                                      '  ' +
                                      (state.getCategoriesResponseModel
                                              .quotes[index].author ??
                                          ''),
                                  style: AppTextStyle.f12W450,
                                  maxLines: 3,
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
                      itemCount: state.getCategoriesResponseModel.quotes.length,
                      padding: EdgeInsets.only(bottom: 15),
                      physics: BouncingScrollPhysics(),
                    );
                  }
                } else {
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
