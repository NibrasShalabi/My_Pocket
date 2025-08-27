import 'package:flutter/material.dart';
import 'package:my_pocket/core/constant/colors.dart';
import 'package:my_pocket/view/login/controller/user_controller.dart';
import 'package:my_pocket/wedgit/card_list.dart';
import '../../../wedgit/card_wallet.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';

import '../controller/transaction_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override

  Widget build(BuildContext context) {
    final transactionController = Get.put(TransactionController());
    final userController = Get.put(UserController());
    transactionController.fetchTransactions();

    userController.fetchUser(); // تحميل البيانات عند الدخول للصفحة

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.background,
        title:  Obx(() => Text(
          userController.userName,
          style: TextStyle(color: AppColor.text),
        )),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_active, color: AppColor.prim),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CardWallet(),
              CardList(),


            ],
          ),
        ),
      ),
      floatingActionButton: SpeedDial(
        backgroundColor: AppColor.prim,
        foregroundColor: Colors.black,
        animatedIcon: AnimatedIcons.menu_close,
        overlayColor: Colors.black,
        icon: Icons.add,
        overlayOpacity: 0.5,
        children: [
          SpeedDialChild(
            child: Icon(Icons.add),
            label: 'إضافة عملية',
            onTap: () => Get.toNamed('/add-item'),
          ),
          SpeedDialChild(
            child: Icon(Icons.report),
            label: 'تقرير شهري',
            onTap: () => Get.toNamed('/monthly-report'),
          ),
          SpeedDialChild(
            child: Icon(Icons.note_add),
            label: 'أضافة ميزانية',
            onTap: () => Get.toNamed('/budget'),
          ),
        ],
      ),
    );
  }
}
