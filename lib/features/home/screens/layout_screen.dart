import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/features/home/screens/home_screen.dart';
import 'package:my_ecommerce/features/profile/screens/profile_screen.dart';
import 'package:my_ecommerce/features/splash/splash_screen.dart';

import '../../../core/constants/app_const.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_cubit.dart';
import '../../../core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_state.dart';
import '../../../core/widgets/bottom_navigation_bar/bottom_navigation_bar_item.dart';
import '../../notifications/screens/notification_screen.dart';
import '../../orders/screens/order_screen.dart';

class LayoutScreen extends StatelessWidget {
  LayoutScreen({super.key});

  List<Widget> pages = [
    HomeScreen(),
    NotificationScreen(),
    OrderScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavigationBarCubit,
        ChangeBottomNavigationIndexState>(
      builder: (context, state) {
        return Scaffold(
          /*appBar: AppBar(
            backgroundColor: Colors.green,
            title: Text('This is my application Clot'),
          ),*/
          body: pages[state.pageIndex],
          bottomNavigationBar: SizedBox(
            height: 100,
            child: BottomNavigationBar(
              currentIndex: state.pageIndex,
              elevation: 10,
              type: BottomNavigationBarType.fixed,
              onTap: (index) {
                context
                    .read<BottomNavigationBarCubit>()
                    .changePageIndex(newPageIndex: index);
              },
              items: [
                bottomNavBarItem(
                    label: 'Home',
                    icon: state.pageIndex == 0
                        ? AppImages.selectedHomeIcon
                        : AppImages.unselectedHomeIcon),
                bottomNavBarItem(
                    label: 'Notifications',
                    icon: state.pageIndex == 1
                        ? AppImages.selectedNotificationIcon
                        : AppImages.unselectedNotificationIcon),
                bottomNavBarItem(
                    label: 'Orders',
                    icon: state.pageIndex == 2
                        ? AppImages.selectedOrderIcon
                        : AppImages.unselectedOrderIcon),
                bottomNavBarItem(
                    label: 'Profile',
                    icon: state.pageIndex == 3
                        ? AppImages.selectedProfileIcon
                        : AppImages.unselectedProfileIcon),
              ],
            ),
          ),
        );
      },
    );
  }
}
