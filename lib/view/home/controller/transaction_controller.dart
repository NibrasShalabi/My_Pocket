import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../../data/services/dio_clinet.dart';
import '../../../data/models/transaction_model.dart'; // أنشئ هذا الموديل إذا ما كان موجود

class TransactionController extends GetxController {
  RxList<TransactionModel> transactions = <TransactionModel>[].obs;
  var isLoading = false.obs;

  Future<void> fetchTransactions() async {
    try {
      isLoading.value = true;
      final response = await DioClient().dio.get('/expenses'); // أو '/amounts' حسب النوع
      final List data = response.data['data'];
      transactions.value = data.map((e) => TransactionModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("خطأ", "فشل تحميل العمليات");
    } finally {
      isLoading.value = false;
    }
  }

  void addTransaction(TransactionModel transaction) {
    transactions.add(transaction);
  }
}
