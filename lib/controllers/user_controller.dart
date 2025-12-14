import 'package:get/get.dart';

class UserController extends GetxController {
  RxString name = ''.obs;
  RxInt age = 0.obs;

  void setName(String value) {
    name.value = value;
  }

  void setAge(String value) {
    age.value = int.tryParse(value) ?? 0;
  }
}
