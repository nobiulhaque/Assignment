import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/modules/assignment_1/onboarding/onbording_view.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AnimatedSplashScreen(
      splashIconSize: double.infinity,
      backgroundColor: AppColors.background,
      duration: 3000,
      splashTransition: SplashTransition.fadeTransition,
      centered: true,
      nextScreen: const OnboardingScreen(),
      splash: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 190),

              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Image.asset(
                    'assets/img/img0.png',
                    height: 160,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              /// 🧩 Title
              Align(
                alignment: Alignment.center,
                child: Text(
                  'Theory test in my language',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                    fontSize: 26,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              /// 📄 Subtitle
              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: screenWidth * 0.7),
                  child: Text(
                    'I must write the real test will be in English language and this app just helps you to understand the materials in your language',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
              Spacer(),
              /// 🔄 Loading Animation
              Lottie.asset('assets/lottie/loading.json', height: 100),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
