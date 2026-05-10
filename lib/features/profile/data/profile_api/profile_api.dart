import 'dart:convert';

import 'package:ecommerce_app_api_26/features/profile/data/models/profile_error_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/api/end_point.dart';
import '../../../../core/storage/storage_helper.dart';
import '../models/profile_model.dart';

class ProfileApi {
  Future<ProfileModel>getProfile() async {
    Uri url = Uri.parse(EndPoint.baseUrl + EndPoint.getProfile);
    var response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${StorageHelper.getToken()}',
      },
    );
    var json = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      ProfileModel profileModel = ProfileModel.fromJson(json);
      return profileModel;
    } else {
      ProfileErrorModel errorModel = ProfileErrorModel.fromJson(json);
      throw Exception("errorModel.message");
    }
  }
}