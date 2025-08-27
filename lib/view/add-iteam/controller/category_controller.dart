import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../../data/models/category_model.dart';
import '../../../data/services/dio_clinet.dart';

class CategoryController extends GetxController {
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  var selectedCategory = Rxn<CategoryModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      final response = await DioClient().dio.get('/categories');

      final List data = response.data['data'];

      categories.value = data.map((e) => CategoryModel.fromJson(e)).toList();

      if (categories.isNotEmpty && selectedCategory.value == null) {
        selectedCategory.value = categories.first;
      }

    } catch (e) {
      Get.snackbar("خطأ", "فشل تحميل التصنيفات");
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(CategoryModel? category) {
    selectedCategory.value = category;
  }
}
