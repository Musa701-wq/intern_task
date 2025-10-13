import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intern_task/models/list_model.dart';

class ListScreenController extends GetxController {
  var listData = <ListModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchDataFromApi();
  }

  Future<void> fetchDataFromApi() async {
    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

    try {
      final response = await http.get(
        url,
        headers: {"Accept": "application/json", "User-Agent": "FlutterApp/1.0"},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        listData.value = jsonList.map((e) => ListModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      print(" Error: $e");
    }
  }
}
