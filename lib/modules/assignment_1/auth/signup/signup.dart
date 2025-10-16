import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/back_button.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:eduline_app/core/widgets/custom_success_dialog.dart';
import 'package:eduline_app/core/widgets/txt_field1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  // Placeholder variable for password strength value (0 to 4 segments)
  final int _passwordStrengthSegments = 2; // Example value

  // Function to build the segmented strength bar
  Widget _buildStrengthSegment(int segmentIndex, int totalSegments) {
    // Determine the color based on the current strength
    Color color = segmentIndex < _passwordStrengthSegments
        ? AppColors
              .primaryLight // Use the primary color for 'active' segments
        : AppColors.background; // Use background color for 'inactive' segments

    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(
          right: segmentIndex < totalSegments - 1 ? 4.0 : 0,
        ),
        child: Container(
          height: 4.0,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The total number of segments in the strength indicator
    const int totalSegments = 4;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //Back Button
              Align(alignment: Alignment.centerLeft, child: CBackButton()),
              const SizedBox(height: 20),

              //Title (Retained the style, but only displaying the text)
              const Text(
                'Welcome to Eduline',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 26, // Smaller size based on image
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5), // Smaller space
              //Subtitle
              const Text(
                'Let’s join to Eduline learning ecosystem & meet our professional mentor. It’s Free!',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ), // Smaller font size
                // Removed textAlign: TextAlign.center to align left
              ),
              const SizedBox(height: 30),

              //Email Label + TextField
              const InputField(
                hintText: 'pristia@gmail.com',
                labelText: 'Email Address',
              ),
              const SizedBox(height: 15),

              //Name Label + TextField
              const InputField(
                hintText: 'Pristia Candra',
                labelText: 'Full Name',
              ),
              const SizedBox(height: 15),

              //Password Label + TextField
              const InputField(
                hintText: '********',
                labelText: 'Password',
                isPassword: true,
              ),
              const SizedBox(height: 10),
              // Password Strength Meter (Segmented)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Segments
                  _buildStrengthSegment(0, totalSegments),
                  _buildStrengthSegment(1, totalSegments),
                  _buildStrengthSegment(2, totalSegments),
                  _buildStrengthSegment(3, totalSegments),
                  const SizedBox(width: 8),

                  // Strength Text (e.g., 'Strong')
                  Text(
                    'Strong',
                    style: TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Password condition message
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'At least 8 characters with a combination of letters and numbers',
                      style: TextStyle(color: Colors.green, fontSize: 14),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Sign Up Button (Updated style and text)
              CustomButton1(
                text: 'Sign Up',
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible:
                        false, // prevents closing by tapping outside
                    builder: (context) {
                      return CustomSuccessDialog(
                        imagePath: 'assets/img/img4.png',
                        title: 'Successfully Registered',
                        message:
                            'Your account has been registered successfully, now let’s enjoy our features!',
                        onPressed: () {
                          Navigator.pop(context); // close dialog
                          Get.toNamed('/login'); // go to login page
                        },
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 20),
              // Already have an account? Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Get.toNamed('/login');
                      Get.back();
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }
}
