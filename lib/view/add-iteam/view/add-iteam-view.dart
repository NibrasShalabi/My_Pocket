import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_pocket/core/constant/colors.dart';
import 'package:my_pocket/view/add-iteam/controller/additeam_controller.dart';
import '../../../wedgit/custom_button.dart';
import '../../../wedgit/custom_textfield.dart';
import '../controller/category_controller.dart';

class AddIteamView extends StatelessWidget {
  final controller = Get.put(AdditeamController());
  final categoryController = Get.put(CategoryController());
  final newCategoryTextController = TextEditingController();

  AddIteamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.toNamed('/home'),
          icon: Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: AppColor.background,
        title: Text('إضافة تصنيف جديد',
            style: TextStyle(fontSize: 20.sp, color: Colors.white)),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 40.w),
        children: [
          // 🟢 إنشاء تصنيف جديد
          Text('إنشاء تصنيف جديد',
              style: TextStyle(fontSize: 18.sp, color: Colors.white)),
          SizedBox(height: 8.h),
          CustomTextField(
            borderColor: AppColor.prim,
            controller: newCategoryTextController,
            hintText: 'أدخل اسم التصنيف',
          ),
          Center(
            child: CustomButton(
              text: 'حفظ',
              onPressed: () {
                controller.createCategory(newCategoryTextController.text);
                newCategoryTextController.clear();
              },
            ),
          ),

          SizedBox(height: 24.h),

          // 🟠 اختيار التصنيف - Bottom Sheet
          Text('اختر التصنيف',
              style: TextStyle(fontSize: 18.sp, color: Colors.white)),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: AppColor.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) {
                  return Obx(() {
                    if (categoryController.isLoading.value) {
                      return Center(child: CircularProgressIndicator());
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: categoryController.categories.length,
                      separatorBuilder: (_, __) =>
                          Divider(color: Colors.grey),
                      itemBuilder: (context, index) {
                        final category =
                        categoryController.categories[index];
                        return ListTile(
                          title: Text(category.name,
                              style: TextStyle(color: Colors.white)),
                          onTap: () {
                            categoryController.selectCategory(category);
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  });
                },
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: AppColor.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
              ),
              child: Obx(() {
                final selected = categoryController.selectedCategory.value;
                return Text(
                  selected?.name ?? 'اختر التصنيف',
                  style: TextStyle(color: Colors.white),
                );
              }),
            ),
          ),

          SizedBox(height: 20.h),

          // 🟡 المبلغ
          CustomTextField(
            controller: controller.amountController,
            hintText: 'أدخل المبلغ',
            keyboardType: TextInputType.number,
          ),

          // 🔵 نوع العملية
          SizedBox(height: 16.h),
          Text('نوع العملية',
              style: TextStyle(fontSize: 18.sp, color: Colors.white)),
          SizedBox(height: 8.h),
          Obx(() => Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  title:
                  Text('زيادة', style: TextStyle(color: Colors.white)),
                  value: true,
                  groupValue: controller.isIncome.value,
                  onChanged: controller.setIncome,
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  title:
                  Text('صرف', style: TextStyle(color: Colors.white)),
                  value: false,
                  groupValue: controller.isIncome.value,
                  onChanged: controller.setIncome,
                ),
              ),
            ],
          )),

          // 🟣 الوصف
          SizedBox(height: 16.h),
          CustomTextField(
            controller: controller.descriptionController,
            hintText: 'الوصف (اختياري)',
            keyboardType: TextInputType.multiline,
          ),

          SizedBox(height: 24.h),

          // 🔘 زر حفظ العملية
          CustomButton(
            text: 'حفظ العملية',
            onPressed: controller.saveTransaction,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
