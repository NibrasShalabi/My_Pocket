import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:my_pocket/data/services/dio_clinet.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || !email.contains('@') || password.length < 6) {
      Get.snackbar("خطأ", "يرجى إدخال بيانات صحيحة");
      return;
    }

    try {
      isLoading.value = true;

      final response = await DioClient().dio.post('/login', data: {
        'email': email,
        'password': password,
      });

      final token = response.data['token'];
      if (token != null) {
        DioClient().updateToken(token);
        Get.snackbar("نجاح", "تم تسجيل الدخول بنجاح");
        Get.offAllNamed('/home');
      } else {
        Get.snackbar("خطأ", "لم يتم استلام التوكن");
      }
    } catch (e) {
      if (e is DioException && e.response != null) {
        Get.snackbar("خطأ", e.response?.data['message'] ?? "بيانات خاطئة");
      } else {
        Get.snackbar("خطأ", "فشل الاتصال بالسيرفر");
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
