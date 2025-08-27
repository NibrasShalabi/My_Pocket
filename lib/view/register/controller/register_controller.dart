import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:my_pocket/data/services/dio_clinet.dart';

class AuthController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.length < 8) {
      Get.snackbar("Erorr", "يرجى تعبئة جميع الحقول بشكل صحيح");
      return;
    }

    try {
      isLoading.value = true;

      final response = await DioClient().dio.post('/register', data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': password,
      });

      Get.snackbar("تم", "تم إنشاء الحساب بنجاح");
      Get.toNamed('/login');

    } catch (e) {
      if (e is DioException && e.response != null) {
        Get.snackbar("خطأ", e.response?.data['message'] ?? "حدث خطأ أثناء التسجيل");
      } else {
        Get.snackbar("خطأ", "فشل الاتصال بالسيرفر");
      }
    } finally {
      isLoading.value = false;
    }
  }
}
