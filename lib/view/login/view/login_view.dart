import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_pocket/view/login/controller/login_controller.dart';
import '../../../core/constant/colors.dart';
import '../../../wedgit/custom_button.dart';
import '../../../wedgit/custom_textfield.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final loginController  = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 40),
              child: Text(
                "Welcome \nTo your Pocket",
                style: TextStyle(color: AppColor.text, fontSize: 30.sp),
              ),
            ),
            Center(
              heightFactor: 2,
              child: Column(
                children: [
                  CustomTextField(
                    controller: loginController.emailController,
                    borderColor: AppColor.prim,
                    hintText: 'user@gmail.com',
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter The Email';
                      if (!value.contains('@')) return 'Wrong Email';
                      return null;
                    },
                  ),
                  CustomTextField(
                    controller: loginController.passwordController,
                    borderColor: AppColor.prim,
                    hintText: 'Password',
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.length < 6) return 'Wrong Passwordً';
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  Obx(() => loginController.isLoading.value
                      ? CircularProgressIndicator()
                      : CustomButton(
                    width: 350.h,
                    text: "تسجيل الدخول",
                    onPressed: loginController.login,
                    backgroundColor: AppColor.prim,
                    textColor: Colors.black,
                    icon: Icon(Icons.login, color: Colors.black),
                  )),
                  SizedBox(height: 20.h),
                  CustomButton(
                    width: 350.h,
                    text: "انشاء حساب",
                    onPressed: () {
                      Get.toNamed('/register');
                    },
                    backgroundColor: AppColor.prim,
                    textColor: Colors.black,
                    icon: Icon(Icons.create, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
