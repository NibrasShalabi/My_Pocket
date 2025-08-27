import 'package:get/get.dart';
import 'package:my_pocket/data/services/dio_clinet.dart';
import '../../../data/models/expenseitem _model.dart';

class ExpenseController extends GetxController {
  RxList<ExpenseItem > expenses = <ExpenseItem >[].obs;
  var isLoading = false.obs;

  Future<void> fetchExpenses() async {
    try {
      isLoading.value = true;
      final response = await DioClient().dio.get('/expenses');
      final List data = response.data;
      expenses.value = data.map((e) => ExpenseItem.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateExpense(ExpenseItem  expense) async {
    try {
      final response = await DioClient().dio.put('/expenses/${expense.id}', data: {
        'tittle': expense.tittle,
        'description': expense.description,
        'amount': expense.amount,
      });

      int index = expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        expenses[index] = ExpenseItem.fromJson(response.data);
        expenses.refresh();
      }

      Get.snackbar("تم", "تم تعديل المصروف");
    } catch (e) {
      Get.snackbar("خطأ", "فشل تعديل المصروف");
    }
  }

  Future<void> deleteExpense(int id) async {
    try {
      await DioClient().dio.delete('/expenses/$id');
      expenses.removeWhere((e) => e.id == id);
      Get.snackbar("تم", "تم حذف المصروف");
    } catch (e) {
      Get.snackbar("خطأ", "فشل حذف المصروف");
    }
  }
}
