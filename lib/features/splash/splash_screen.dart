import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_ecommerce/features/authentication/screens/login_screen.dart';
import 'package:my_ecommerce/features/splash/onboarding_screen.dart';
import '../../core/constants/app_const.dart';
import '../../core/constants/app_images.dart';
import '../authentication/screens/tell_us_about_yourself_screen.dart';
import '../home/screens/layout_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) =>
              ((box.read(AppConstants.isFirstOpen) ?? true) == true)
                  ? OnboardingScreen()
                  : ((box.read(AppConstants.tokenLoggedIn) ?? '').isNotEmpty)
                      ? LayoutScreen()
                      : LoginScreen(),
        ),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple,
      body: Center(
        child: Lottie.asset(AppImages.ecommerceLottieFile),
      ),
    );
  }
}
