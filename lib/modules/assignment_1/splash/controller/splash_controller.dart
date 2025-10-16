import 'package:eduline_app/modules/assignment_3/hive_service.dart';
import 'package:eduline_app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final HiveService _hiveService = HiveService();

  @override
  void onReady() {
    super.onReady();
    _goNext();
  }

  void _goNext() async {
    await Future.delayed(const Duration(seconds: 2)); // splash delay

    if (_hiveService.isFirstTime()) {
      _hiveService.setFirstTimeFalse();
      Get.offAllNamed(Routes.onboarding);
    } else {
      Get.offAllNamed(Routes.login);
    }
  }
}
