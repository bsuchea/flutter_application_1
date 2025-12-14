import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';

class ApiService {
  static const String apiUrl = "https://sale-api-test.houseofcoders.dev/api/settings/categories";
  static const String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6ImNsaWVudCIsInN1YiI6IjEiLCJqdGkiOiJlMGI5ODYwNS0yZTkwLTQwZDgtOTNhNy0wMDYzMjdjZjFhYzUiLCJVc2VySWQiOiIxIiwibmJmIjoxNzY1MDk5MDUxLCJleHAiOjE3NjUxMTcwNTEsImlhdCI6MTc2NTA5OTA1MSwiaXNzIjoiaHR0cHM6Ly9sb2NhbGhvc3Q6NTAwOSIsImF1ZCI6Imh0dHBzOi8vbG9jYWxob3N0OjUwMDkifQ.T5LsKgTlVBE62N6tt2a_yfDl2HEcL4puPdas2vi8sHE";

  static Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      List list = jsonData["data"]["Data"];
      return list.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data: ${response.statusCode}");
    }
  }
}
