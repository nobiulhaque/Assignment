import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:eduline_app/core/widgets/txt_field1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; 

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // State for the "Remember Me" checkbox
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        // Scroll view setup for full-screen content centering
        physics: const ClampingScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: screenHeight,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              // Center the content vertically
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo/Icon
                Image.asset( 
                  'assets/img/img3.png',
                  height: 90,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),

                // Main Title
                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),

                // Subtitle/Instruction Text
                const Text(
                  'Please login first to start your Theory Test.',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Email Address Input Field
                const InputField(
                  hintText: 'pristia@gmail.com',
                  labelText: 'Email Address',
                ),
                const SizedBox(height: 15),

                // Password Input Field
                const InputField(
                  labelText: 'Password',
                  hintText: '**********',
                  isPassword: true,
                ),
                const SizedBox(height: 10),

                // Remember Me Checkbox and Forgot Password Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Remember Me Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (bool? newValue) {
                            setState(() {
                              _rememberMe = newValue ?? false;
                            });
                          },
                          activeColor: AppColors.primaryBlue,
                          side: const BorderSide(
                            color: AppColors.lightGrey,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                        ),
                        const Text(
                          'Remember Me',
                          style: TextStyle(color: AppColors.textLight),
                        ),
                      ],
                    ),

                    // Forgot Password Link
                    GestureDetector(
                      onTap: () {
                        Get.toNamed('/email_check');
                      },
                      child: const Text(
                        'Forgot Password',
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Login Button
                CustomButton1(
                  text: 'Sign In',
                  onPressed: () {
                    Get.toNamed('/location-permission');
                  },
                ),
                const SizedBox(height: 20),

                // "Create Account" Link (GetX Navigation)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'New to Theory Test?',
                      style: TextStyle(color: AppColors.textLight),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed('/signup'); 
                      },
                      child: const Text(
                        ' Create Account',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}