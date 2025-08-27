// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// import '../../../data/models/transaction_model.dart';
// import '../../../data/services/dio_clinet.dart';
//
// class TransactionController extends GetxController {
//   RxList<TransactionModel> transactions = <TransactionModel>[].obs;
//   var isLoading = false.obs;
//   RxDouble wallet = 0.0.obs;
//
//   Future<void> fetchTransactions() async {
//     try {
//       isLoading.value = true;
//       final response = await DioClient().dio.get('/expenses');
//       final List data = response.data['data'];
//       transactions.value = data.map((e) => TransactionModel.fromJson(e)).toList();
//     } catch (e) {
//       Get.snackbar("خطأ", "فشل تحميل العمليات");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   Future<void> saveTransaction(Map<String, dynamic> data) async {
//     try {
//       final response = await DioClient().dio.post('/expenses', data: data);
//       wallet.value = double.tryParse(response.data['wallet'].toString()) ?? 0.0;
//       fetchTransactions(); // لتحديث العمليات
//     } catch (e) {
//       Get.snackbar("خطأ", "فشل حفظ العملية");
//     }
//   }
// }
