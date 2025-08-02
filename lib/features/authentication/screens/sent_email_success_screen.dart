import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_ecommerce/core/constants/app_images.dart';
import 'package:my_ecommerce/core/widgets/main_button.dart';

import 'login_screen.dart';

class SentEmailSuccessScreen extends StatelessWidget {
  const SentEmailSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(AppImages.sendEmailPic),
            ),
            SizedBox(
              height: 24,
            ),
            Text("We Sent you an Email to reset your password."),
            SizedBox(
              height: 24,
            ),
            MainButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              },
              title: 'Return to Login',
              width: 100,
            )
          ],
        ),
      ),
    );
  }
}
