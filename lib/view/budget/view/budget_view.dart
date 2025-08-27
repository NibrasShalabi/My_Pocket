import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_pocket/core/constant/colors.dart';
import 'package:my_pocket/view/budget/controller/budget_controller.dart';

class BudgetView extends StatelessWidget {
  final controller = Get.put(BudgetController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController budgetInput = TextEditingController();

  BudgetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة الميزانية', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColor.background,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => controller.budget.value > 0
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "الميزانية الحالية:",
                  style: TextStyle(fontSize: 18.sp, color: Colors.white),
                ),
                SizedBox(height: 8.h),
                Text(
                  "${controller.budget.value.toStringAsFixed(2)} \$",
                  style: TextStyle(
                      fontSize: 22.sp,
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20.h),
                ElevatedButton.icon(
                  onPressed: controller.deleteBudget,
                  icon: Icon(Icons.delete),
                  label: Text("حذف الميزانية"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            )
                : Text(
              "لم يتم تعيين ميزانية بعد",
              style: TextStyle(fontSize: 16.sp, color: Colors.white),
            )),
            Divider(color: Colors.grey),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: budgetInput,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "أدخل الميزانية",
                      labelStyle: TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: AppColor.card,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    style: TextStyle(color: Colors.white),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "الرجاء إدخال الميزانية";
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return "الرجاء إدخال رقم صالح";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12.h),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final value = double.parse(budgetInput.text.trim());
                        controller.setBudget(value);
                        budgetInput.clear();
                      }
                    },
                    icon: Icon(Icons.save),
                    label: Text("حفظ الميزانية"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.prim,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: AppColor.background,
    );
  }
}
