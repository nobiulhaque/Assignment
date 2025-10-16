import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationPrtmission extends StatelessWidget {
  const LocationPrtmission({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Image
                Image.asset('assets/img/img6.png', width: 150, height: 150),
                const SizedBox(height: 20),
                // Text
                const Text(
                  "Enable Location",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: const Text(
                    "Kindly allow us to access your location to provide you with suggestions for nearby salons",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 20),
                // Button
                CustomButton1(
                  text: 'Enable',
                  onPressed: () {
                    Get.toNamed('/language-select');
                  },
                ),

                const SizedBox(height: 20),
                // Skip Button
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/language-select');
                  },
                  child: const Text(
                    "Skip, Not Now",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
