import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:swipe_and_type/Utils/app_url/app_url.dart';
import 'package:swipe_and_type/api/dataModel/nearbyUsersResponseDataModal.dart';
import 'package:swipe_and_type/serviceClass/BaseApiServices.dart';
import 'package:swipe_and_type/serviceClass/NetworkApiServices.dart';

class DistanceRepository {
  final BaseApiService _apiService = NetworkApiService.instance;

  Future<dynamic> getNearbyUsers(dynamic data) async {
    try {
      dynamic response =
          await _apiService.postResponse(AppUrl.getCloseUsers, data);
      return response;
    } catch (e) {
      debugPrint("error in users repo ${e.toString()}");
      rethrow;
    }
  }

  Future<dynamic> sendNotification(dynamic data) async {
    try {
      dynamic response =
      await _apiService.postResponse(AppUrl.sendNotification, data);
      return response;
    } catch (e) {
      debugPrint("error in notifications repo ${e.toString()}");
      rethrow;
    }
  }
}
