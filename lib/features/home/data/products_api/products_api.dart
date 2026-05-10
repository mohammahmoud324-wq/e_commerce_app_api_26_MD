import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/api/end_point.dart';
import '../models/product_model.dart';

class ProductsApi {
  Future<List<ProductModel>>getAllProducts() async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.getAllProducts);
    var response = await http.get(url);
    var json = jsonDecode(response.body) as List;
    List<ProductModel> products = json.map((element) {
      return ProductModel.fromJson(element);
    }).toList();
    return products;
  }
  Future<List<ProductModel>>getProductByCategory(int categoryId) async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.getAllProducts+"?categoryId=$categoryId");
    var response = await http.get(url);
    var json = jsonDecode(response.body) as List;
    List<ProductModel> products = json.map((element) {
      return ProductModel.fromJson(element);
    }).toList();
    return products;
  }
}
