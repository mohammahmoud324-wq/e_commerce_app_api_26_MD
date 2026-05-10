import 'dart:convert';

import 'package:ecommerce_app_api_26/features/categories/data/models/category_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/api/end_point.dart';

class CategoriesApi {
  Future<List<CategoryModel>> getAllCategories() async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.getAllCategories);
    var response = await http.get(url);
    var json = jsonDecode(response.body) as List;
    List<CategoryModel> categories = json.map((element) {
      return CategoryModel.fromJson(element);
    }).toList();
    return categories;
  }
}
