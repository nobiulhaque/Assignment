import 'package:eduline_app/modules/assignment_1/auth/login/login.dart';
import 'package:eduline_app/modules/assignment_1/auth/reset_pass/check_email_screen.dart';
import 'package:eduline_app/modules/assignment_1/auth/reset_pass/reset_pass_screen.dart';
import 'package:eduline_app/modules/assignment_1/auth/reset_pass/verify_code_screen.dart';
import 'package:eduline_app/modules/assignment_1/auth/signup/signup.dart';
import 'package:eduline_app/modules/assignment_1/language/language_select_screen.dart';
import 'package:eduline_app/modules/assignment_1/location/location_prtmission.dart';
import 'package:eduline_app/modules/assignment_1/onboarding/onbording_view.dart';
import 'package:eduline_app/modules/assignment_1/splash/splash_binding.dart';
import 'package:eduline_app/modules/assignment_1/splash/splash_screen.dart';
import 'package:eduline_app/modules/assignment_2/api_intrigrate.dart';
import 'package:get/get.dart';

class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup'; 
  static const emailCheck = '/email_check';
  static const resetPassword = '/reset-password';
  static const verifyCode = '/verify-code';
  static const locationPermission = '/location-permission';
  static const languageSelect = '/language-select';
  static const apiIntrigrate = '/api-intrigrate';
}

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => const OnboardingScreen(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const Login(),
    ),
    GetPage(
      name: Routes.signup,
      page: () => const Signup(),
    ),
    GetPage(
      name: Routes.emailCheck,
      page: () => const CheckEmailScreen(),
    ),
    GetPage(
      name: Routes.resetPassword,
      page: () => const ResetPassScreen(),
    ),
    GetPage(
      name: Routes.verifyCode,
      page: () => const VerifyCodeScreen(),
    ),
    GetPage(
      name: Routes.locationPermission,
      page: () => const LocationPrtmission(),
    ),
    GetPage(
      name: Routes.languageSelect,
      page: () => const LanguageSelectScreen(),
    ),
    GetPage(
      name: Routes.apiIntrigrate,
      page: () => TodoScreen(),
    ),
  ];
}