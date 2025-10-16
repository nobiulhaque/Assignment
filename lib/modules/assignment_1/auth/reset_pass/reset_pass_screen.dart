import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/back_button.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:eduline_app/core/widgets/txt_field1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPassScreen extends StatelessWidget {
  const ResetPassScreen({super.key});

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
                'Reset Password',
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
                  'Your password must be at least 8 characters long and include a combination of letters, numbers',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              SizedBox(height: 40),
              //New_Pass Input Field
              InputField(
                labelText: 'New Password',
                hintText: '**********',
                isPassword: true,
              ),
              SizedBox(height: 15),
              //Confirm_New_Pass Input Field
              InputField(
                labelText: 'Confirm New Password',
                hintText: '**********',
                isPassword: true,
              ),
              SizedBox(height: 40),
              // Spacer(),
              //Continue Button
              CustomButton1(text: 'Submit', onPressed: () {
                Get.toNamed('/verify-code');
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}