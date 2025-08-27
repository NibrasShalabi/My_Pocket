import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/services/dio_clinet.dart';
import '../../../data/models/category_model.dart';
import '../../budget/controller/budget_controller.dart';
import '../../home/controller/transaction_controller.dart';
import 'category_controller.dart';

class AdditeamController extends GetxController {
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  var isIncome = true.obs;

  final budgetController = Get.put(BudgetController());


  // نستخدم كنترولر التصنيفات
  final categoryController = Get.find<CategoryController>();

  // دالة حفظ تصنيف جديد
  Future<void> createCategory(String name) async {
    final newName = name.trim();

    if (newName.isEmpty) {
      Get.snackbar("خطأ", "يرجى إدخال اسم التصنيف");
      return;
    }

    try {
      final response = await DioClient().dio.post('/categories', data: {
        'name': newName,
      });
      await categoryController.fetchCategories(); // ← بعد الحفظ

      final newCategory = CategoryModel.fromJson(response.data);
      categoryController.categories.add(newCategory);
      categoryController.selectedCategory.value = newCategory;

      Get.snackbar("تم", "تم حفظ التصنيف بنجاح");

    } catch (e) {
      Get.snackbar("خطأ", "فشل في حفظ التصنيف");
    }
  }

  // تغيير نوع العملية (زيادة / صرف)
  void setIncome(bool? value) {
    if (value != null) isIncome.value = value;
  }

  // دالة حفظ العملية المالية
  Future<void> saveTransaction() async {
    final amount = amountController.text.trim();
    final description = descriptionController.text.trim();
    final selectedCategory = categoryController.selectedCategory.value;

    // تحقق من صحة المبلغ
    if (amount.isEmpty || double.tryParse(amount) == null) {
      showAlert("خطأ", "يرجى إدخال مبلغ صالح");
      return;
    }

    // تحقق من اختيار التصنيف
    if (selectedCategory == null) {
      showAlert("خطأ", "يرجى اختيار تصنيف");
      return;
    }

    final parsedAmount = double.parse(amount);

    // التحقق من تجاوز الميزانية في حال كانت العملية صرف
    if (!isIncome.value) {
      final newTotalSpent = parsedAmount +
          Get.find<TransactionController>()
              .transactions
              .where((tx) => !tx.isIncome)
              .fold(0.0, (sum, tx) => sum + tx.amount);

      if (newTotalSpent > budgetController.budget.value) {
        showAlert("تحذير", "لقد تجاوزت الميزانية المحددة!");
      }
    }

    final data = {
      'amount': parsedAmount,
      'user_id': 2, // غيّرها حسب ID المستخدم
      'category_id': selectedCategory.id,
      'type': isIncome.value ? 'input' : 'output',
      'description': description,
      'date': DateTime.now().toIso8601String().split('T').first,
    };

    print("🚀 Sending transaction: $data");

    try {
      final response = await DioClient().dio.post('/expenses', data: data);
      print("✅ Saved transaction: ${response.data}");

      final savedData = response.data['expense'];
      final newTransaction = TransactionModel.fromJson(savedData);
      Get.find<TransactionController>().addTransaction(newTransaction);

      showAlert("تم", "تم حفظ العملية بنجاح");

      amountController.clear();
      descriptionController.clear();
      categoryController.selectedCategory.value = null;

    } catch (e) {
      print("❌ Error during saveTransaction: $e");
      if (e is DioException) {
        print("❌ Response: ${e.response?.data}");
      }
      showAlert("خطأ", "فشل في حفظ العملية");
    }
  }
}
void showAlert(String title, String message) {
  if (GetPlatform.isWeb) {
    // التنبيه على الويب
    Get.defaultDialog(
      title: title,
      middleText: message,
      confirm: TextButton(
        onPressed: () =>   Get.toNamed('/home'),
        child: const Text("موافق"),
      ),
    );
  } else {
    // التنبيه على الموبايل
    Get.snackbar(
      title,
      message,
      backgroundColor: title == "تحذير" ? Colors.redAccent : null,
      colorText: Colors.white,
    );
  }
}
