import 'package:get/get.dart';

class BudgetController extends GetxController {
  var budget = 0.0.obs;

  void setBudget(double value) {
    budget.value = value;
    Get.snackbar("تم", "تم حفظ الميزانية بنجاح");
  }

  void deleteBudget() {
    budget.value = 0;
    Get.snackbar("تم", "تم حذف الميزانية");
  }
}
