import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_pocket/view/home/controller/transaction_controller.dart';
import '../core/constant/colors.dart';

class CardWallet extends StatelessWidget {
  const CardWallet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TransactionController>();

    return Obx(() {
      double total = 0;

      for (var tx in controller.transactions) {
        total += tx.isIncome ? tx.amount : -tx.amount;
      }

      return Padding(
        padding: EdgeInsets.all(10),
        child: Container(
          width: 400.w,
          padding: EdgeInsets.all(16.w),
          margin: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColor.background,
            borderRadius: BorderRadius.circular(22.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Wallet',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                total.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColor.prim,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
