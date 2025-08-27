import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_pocket/view/home/controller/transaction_controller.dart';

class MonthlyReportController extends GetxController {
  final transactionController = Get.find<TransactionController>();

  RxDouble totalIncome = 0.0.obs;
  RxDouble totalExpense = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    calculateTotals();
    ever(transactionController.transactions, (_) => calculateTotals());
  }

  void calculateTotals() {
    double income = 0;
    double expense = 0;
    for (var t in transactionController.transactions) {
      if (t.isIncome) {
        income += t.amount;
      } else {
        expense += t.amount.abs();
      }
    }
    totalIncome.value = income;
    totalExpense.value = expense;
  }

  List<Map<String, dynamic>> get expenseSummary {
    final Map<String, double> summary = {};
    for (var t in transactionController.transactions.where((t) => !t.isIncome)) {
      summary[t.categoryName] = (summary[t.categoryName] ?? 0) + t.amount.abs();
    }
    return summary.entries.map((e) => {'title': e.key, 'amount': e.value}).toList();
  }

  List<PieChartSectionData> generateChartSections() {
    final total = expenseSummary.fold(0.0, (sum, item) => sum + item['amount']);
    return expenseSummary.asMap().map((index, e) {
      final percentage = (e['amount'] / total) * 100;

      // ✅ اللون إجباري أحمر للصرف
      final color = getColorByTitle(e['title']);

      return MapEntry(
        index,
        PieChartSectionData(
          value: percentage,
          title: "${percentage.toStringAsFixed(0)}%",
          radius: 60,
          color: color,
          titleStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    }).values.toList();
  }

  double calculatePercentage(double amount) {
    final total = expenseSummary.fold(0.0, (sum, item) => sum + item['amount']);
    return (amount / total) * 100;
  }

  Color getColorByTitle(String title) {
    switch (title) {
      case "Food":
        return Colors.blue;
      case "Travel Cost":
        return Colors.orange;
      case "Shopping":
        return Colors.purple;
      default:
        return Colors.green;
    }
  }
}
