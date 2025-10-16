import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/back_button.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:eduline_app/core/widgets/txt_field1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              //Back Button
              Align(alignment: Alignment.centerLeft, child: CBackButton()),
              SizedBox(height: 20),

              //Title
              Text(
                'Forgot Password',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 10),
              //subtitle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Text(
                  textAlign: TextAlign.center,
                  'Enter your email, we will send a verification code to email',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              SizedBox(height: 40),
              //Email Input Field
              InputField(
                hintText: 'pristia@gmail.com',
                labelText: 'Email Address',
              ),
              SizedBox(height: 40),
              // Spacer(),
              //Continue Button
              CustomButton1(text: 'Continue', onPressed: () {
                Get.toNamed('/reset-password');
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
