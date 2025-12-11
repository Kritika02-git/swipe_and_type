import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:swipe_and_type/api/repository/distanceRepository.dart';

class DistanceCheckProvider extends ChangeNotifier {

final repo = DistanceRepository();


Future<dynamic> getNearbyUsers(dynamic data) async{
  dynamic response;
  await repo.getNearbyUsers(data).then((value){
    debugPrint("Data ${value['allUsers']}");
    response = value;
 });
  debugPrint("The response is -> $response");
 return response;
}

dynamic _nearbyUsers;
 get nearbyUsers => _nearbyUsers;

set nearbyUsers(dynamic value) {
  _nearbyUsers = value;
  notifyListeners();
}

Future<dynamic> sendNotifications(dynamic data) async{
  dynamic response;
  await repo.sendNotification(data).then((value){
    //debugPrint("Data ${value['allUsers']}");
    response = value;
  });
  debugPrint("The response is -> $response");
  return response;
}
}