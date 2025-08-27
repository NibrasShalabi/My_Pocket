import 'package:get/get.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/services/dio_clinet.dart';

class HomeController extends GetxController {
  RxList<TransactionModel> transactions = <TransactionModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTransactions();
  }

  Future<void> fetchTransactions() async {
    try {
      isLoading.value = true;
      final response = await DioClient().dio.get('/transactions');
      final List data = response.data['data'];
      transactions.value = data.map((e) => TransactionModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("خطأ", "فشل تحميل العمليات");
    } finally {
      isLoading.value = false;
    }
  }
}
