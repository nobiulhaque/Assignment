import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:flutter/material.dart';

class CustomSuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String imagePath; // e.g. assets/images/success.png
  final VoidCallback onPressed; // 🔹 Added this

  const CustomSuccessDialog({
    super.key,
    required this.title,
    required this.message,
    required this.imagePath,
    required this.onPressed, // 🔹 Required since you use it
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // ❌ Close Button
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.only(right: 25, left: 25, bottom: 25),
              child: Column(
                children: [
                  // 🖼️ Custom Image
                  Image.asset(
                    imagePath,
                    height: 150,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 20),
                  
                  // 📝 Title
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // 💬 Message
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // 🔘 Custom Button (CBtn1)
                  CustomButton1(
                    text: 'Continue',
                    onPressed: onPressed,
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}
