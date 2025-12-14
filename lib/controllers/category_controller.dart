import 'package:get/get.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';

class CategoryController extends GetxController {
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxInt selectedId = 0.obs;

  RxBool loading = true.obs;

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }

  void fetchData() async {
    try {
      loading.value = true;
      categories.value = await ApiService.fetchCategories();
    } finally {
      loading.value = false;
    }
  }

  void setSelected(int id) {
    selectedId.value = id;
  }
}
