import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/category_controller.dart';

void main() {
  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,
    home: CategoryDropdownPage(),
  ));
}

class CategoryDropdownPage extends StatelessWidget {
  final CategoryController controller = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GetX Dropdown from API")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          if (controller.loading.value) {
            return Center(child: CircularProgressIndicator());
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select Category:",
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),

              DropdownButtonFormField<int>(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                ),
                isExpanded: true,
                value: controller.selectedId.value == 0
                    ? null
                    : controller.selectedId.value,
                items: controller.categories.map((item) {
                  return DropdownMenuItem(
                    value: item.id,
                    child: Text(item.name),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.setSelected(value!);
                },
              ),

              const SizedBox(height: 30),

              Obx(() => Text(
                    "Selected ID: ${controller.selectedId.value}",
                    style: TextStyle(fontSize: 22),
                  )),
            ],
          );
        }),
      ),
    );
  }
}
