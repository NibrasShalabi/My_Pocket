import 'package:get/get.dart';
import 'package:my_pocket/routes/app_routes.dart';
import 'package:my_pocket/view/add-iteam/view/add-iteam-view.dart';
import 'package:my_pocket/view/budget/view/budget_view.dart';
import 'package:my_pocket/view/home/view/home_view.dart';
import 'package:my_pocket/view/login/view/login_view.dart';
import 'package:my_pocket/view/monthlyreport/view/monthlyreport_view.dart';
import 'package:my_pocket/view/register/view/register_view.dart';

import '../view/splash/view/splash_view.dart';

class AppPages {
  static final List<GetPage> page = [
    GetPage(name: AppRoutes.splash, page: () =>  SplashView()),
    GetPage(name: AppRoutes.home, page: () =>  HomeView()),
    GetPage(name: AppRoutes.login, page: () =>  LoginView()),
    GetPage(name: AppRoutes.register, page: () =>  RegisterView()),
    GetPage(name: AppRoutes.additeam, page: () =>  AddIteamView()),
    GetPage(name: AppRoutes.monthlyreport, page: () =>  MonthlyReportView()),
    GetPage(name: AppRoutes.budget, page: () =>  BudgetView()),
  ];
}
