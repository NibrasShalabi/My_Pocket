import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:my_pocket/view/monthlyreport/controller/monthlyreport_controller.dart';
import 'package:my_pocket/view/home/controller/transaction_controller.dart';

class MonthlyReportView extends StatelessWidget {
  final controller = Get.put(MonthlyReportController());

  MonthlyReportView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final transactionController = Get.find<TransactionController>();

    return Scaffold(
      appBar: AppBar(title: Text('تقرير شهري', style: TextStyle(fontSize: 18.sp))),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSummaryCard('إجمالي الإيرادات', controller.totalIncome.value, Colors.green),
                _buildSummaryCard('إجمالي المصروفات', controller.totalExpense.value, Colors.red),
              ],
            )),
            SizedBox(height: 24.h),
            Text('إحصائيات حسب التصنيفات', style: TextStyle(fontSize: 16.sp)),
            SizedBox(height: 16.h),
            Obx(() => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: AspectRatio(
                    aspectRatio: 1.3,
                    child: PieChart(
                      PieChartData(
                        sections: controller.generateChartSections(),
                        centerSpaceRadius: 40,
                        sectionsSpace: 2,
                        pieTouchData: PieTouchData(enabled: true),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: controller.expenseSummary.map((e) {
                      final color = controller.getColorByTitle(e['title']);
                      final percentage = controller.calculatePercentage(e['amount']);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            CircleAvatar(radius: 5, backgroundColor: color),
                            const SizedBox(width: 8),
                            Expanded(child: Text(e['title'])),
                            Text("${percentage.toStringAsFixed(1)}%"),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            )),
            SizedBox(height: 24.h),
            Text('تفاصيل العمليات', style: TextStyle(fontSize: 16.sp)),
            SizedBox(height: 8.h),
            Expanded(
              child: Obx(() => transactionController.transactions.isEmpty
                  ? Center(child: Text('لا توجد بيانات'))
                  : ListView.builder(
                itemCount: transactionController.transactions.length,
                itemBuilder: (context, index) {
                  final t = transactionController.transactions[index];
                  return ListTile(
                    title: Text(t.categoryName, style: TextStyle(fontSize: 14.sp)),
                    subtitle: Text(t.description ?? '', style: TextStyle(fontSize: 12.sp)),
                    trailing: Text(
                      (t.isIncome ? '+' : '-') + t.amount.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: t.isIncome ? Colors.green : Colors.red,
                      ),
                    ),
                  );
                },
              )),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, double amount, Color color) {
    return Container(
      width: 150.w,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: color.withOpacity(0.1),
        border: Border.all(color: color, width: 1),
      ),
      child: Column(
        children: [
          Text(title, style: TextStyle(fontSize: 14.sp, color: color)),
          SizedBox(height: 8.h),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
