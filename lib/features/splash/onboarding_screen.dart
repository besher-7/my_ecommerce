import 'package:flutter/material.dart';
import 'package:my_ecommerce/core/constants/app_images.dart';
import 'package:my_ecommerce/features/authentication/screens/login_screen.dart';

import '../../core/constants/app_const.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.onboardingImage),
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.all(16),
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
            ),
            Text(
              'This is our ecommerce here you can find all types of products and have alot of offers',
              style: TextStyle(color: Colors.white, fontSize: 25),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.15,
            ),
            MaterialButton(
              onPressed: () {
                box.write(AppConstants.isFirstOpen, false);
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => LoginScreen(),
                  ),
                );
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              height: 50,
              minWidth: 200,
              color: Colors.purple,
              child: Text(
                'Get Started',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
