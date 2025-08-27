import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_pocket/core/constant/colors.dart';
import 'package:my_pocket/data/models/transaction_model.dart';

class ExpenseCard extends StatelessWidget {
  final TransactionModel transaction;

  const ExpenseCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
      color: AppColor.card,
      elevation: 2,
      child: ListTile(
        title: Text(
          transaction.categoryName,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp, color: AppColor.text),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (transaction.description != null && transaction.description!.isNotEmpty)
              Text(
                transaction.description!,
                style: TextStyle(fontSize: 14.sp, color: AppColor.text),
              ),
            SizedBox(height: 4.h),
            Text(
              '⏱️  ${transaction.date ?? ''}', // التاريخ هنا
              style: TextStyle(fontSize: 12.sp, color: Colors.white70),
            ),
          ],
        ),
        trailing: Text(
          '${transaction.amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: transaction.isIncome ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }
}
