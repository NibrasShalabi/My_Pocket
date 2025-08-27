import 'package:get/get.dart';
import 'package:my_pocket/data/services/dio_clinet.dart';
import '../../../data/models/user_model.dart';

class UserController extends GetxController {
  Rxn<UserModel> user = Rxn<UserModel>();
  var isLoading = false.obs;

  Future<void> fetchUser() async {
    try {
      isLoading.value = true;
      final response = await DioClient().dio.get('/user');
      user.value = UserModel.fromJson(response.data);
    } catch (e) {
      Get.snackbar("خطأ", "فشل تحميل بيانات المستخدم");
    } finally {
      isLoading.value = false;
    }
  }

  String get userName => user.value?.name ?? 'المستخدم';
}
