import 'package:flutter/cupertino.dart';

import '../../Utils/app_url/app_url.dart';
import '../../serviceClass/BaseApiServices.dart';
import '../../serviceClass/NetworkApiServices.dart';

class ChatScreenRepository {

  final BaseApiService _apiService = NetworkApiService.instance;

  Future<dynamic> getUserCount(dynamic data) async {
    try {
      dynamic response =
      await _apiService.postResponse(AppUrl.getUserCountMatched, data);
      return response;
    } catch (e) {
      debugPrint("error in chat repo ${e.toString()}");
      rethrow;
    }
  }

}