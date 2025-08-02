import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_ecommerce/core/constants/app_const.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/bloc/text_form_field_cubit.dart';
import 'package:my_ecommerce/core/widgets/filters_widget/bloc/filters_cubit.dart';
import 'package:my_ecommerce/core/widgets/gender_widget/bloc/gender_cubit.dart';
import 'package:my_ecommerce/features/home/bloc/home_cubit.dart';

import 'core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_cubit.dart';
import 'features/authentication/bloc/auth_cubit.dart';
import 'features/notifications/bloc/notifications_cubit.dart';
import 'features/orders/bloc/orders_cubit.dart';
import 'features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) {
            return TextFormFieldCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return AuthCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return BottomNavigationBarCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return HomeCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return GenderCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return NotificationsCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return FiltersCubit();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return OrdersCubit();
          },
        ),
      ],
      child: ScreenUtilInit(
        splitScreenMode: true,
        minTextAdapt: true,
        designSize: const Size(390, 844),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: ThemeData(fontFamily: AppConstants.circularSTD),
          home: SplashScreen(),
        ),
      ),
    );
  }
}
