import 'dart:convert';

import 'package:ecommerce_app_api_26/core/storage/storage_helper.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/creat_model.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/e_creat_model.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/error_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/api/end_point.dart';
import '../models/token_model.dart';

class AuthApi {
  login({required String email, required String password}) async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.login);

    Map<String, String> requestBody = {
      ApiKey.email: email,
      ApiKey.password: password,
    };

    var response = await http.post(
      url,
      body: jsonEncode(requestBody),
      headers: {'Content-Type': 'application/json'},
    );

    var json = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      TokenModel tokenModel = TokenModel.fromJson(json);
      StorageHelper.saveToken(tokenModel.accessToken ?? " ");
      return tokenModel;
    } else {
      Error_Model errorModel = Error_Model.fromJson(json);
      throw Exception(errorModel.message);
    }
  }

  signup({
    required String name,
    required String email,
    required String password,
  }) async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.signup);

    Map<String, String> requestBody = {
      'name': name,
      'email': email,
      'password': password,
      'avatar': 'https://api.lorem.space/image/face?w=640&h=480',
    };

    var response = await http.post(
      url,
      body: jsonEncode(requestBody),
      headers: {'Content-Type': 'application/json'},
    );

    var json = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      CreatModel creatModel = CreatModel.fromJson(json);

      return creatModel;
    } else {
      EcreatModel ecreatModel = EcreatModel.fromJson(json);

      throw Exception(ecreatModel.message);
    }
  }
}
