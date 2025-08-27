import 'dart:async';
import 'package:get/get.dart';
class SplashController extends GetxController {
  @override
  void onInit() {
    print('SplashController onInit ✅');
    super.onInit();
    _startDelay();
  }

  void _startDelay() {
    Timer(const Duration(seconds: 3), () {
      Get.offNamed('/login');
    });
  }
}
