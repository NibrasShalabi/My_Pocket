import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view/home/controller/transaction_controller.dart';
import 'expense_card.dart';

class CardList extends StatelessWidget {
  final controller = Get.put(TransactionController())..fetchTransactions();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      if (controller.transactions.isEmpty) {
        return Center(child: Text('لا توجد عمليات بعد', style: TextStyle(color: Colors.white)));
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: controller.transactions.length,
        itemBuilder: (context, index) {
          final tx = controller.transactions[index];
          return ExpenseCard(transaction: tx); // ✅ هنا التبديل
        },
      );
    });
  }
}
