import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_pocket/view/register/controller/register_controller.dart';
import '../../../core/constant/colors.dart';
import '../../../wedgit/custom_button.dart';
import '../../../wedgit/custom_textfield.dart';
class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  final authController = Get.put(AuthController());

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
                "My Pocket",
                style: TextStyle(color: AppColor.text, fontSize: 30.sp),
              ),
            ),
            Center(
              heightFactor: 2,
              child: Column(
                children: [
                  CustomTextField(
                    hintText: "User Name",
                    controller: authController.nameController,
                    borderColor: AppColor.prim,
                    validator: (value) {
                      if (value == null || value.isEmpty) return "The field is required";
                      return null;
                    },
                  ),
                  CustomTextField(
                    controller: authController.emailController,
                    borderColor: AppColor.prim,
                    hintText: 'user@user.com',
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter The Email';
                      if (!value.contains('@')) return 'Wrong Email';
                      return null;
                    },
                  ),
                  CustomTextField(
                    controller: authController.passwordController,
                    borderColor: AppColor.prim,
                    hintText: 'Password',
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.length < 8) return 'Wrong Passwordً';
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  Obx(() => authController.isLoading.value
                      ? CircularProgressIndicator()
                      : CustomButton(
                    width: 350.h,
                    text: "إنشاء حساب",
                    onPressed: authController.register,
                    backgroundColor: AppColor.prim,
                    textColor: Colors.black,
                    icon: Icon(Icons.login, color: Colors.black),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
