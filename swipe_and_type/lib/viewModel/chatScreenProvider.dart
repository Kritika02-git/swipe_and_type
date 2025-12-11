import 'package:flutter/cupertino.dart';

import '../api/repository/chatScreenRepository.dart';

class ChatScreenProvider extends ChangeNotifier {
  final repo = ChatScreenRepository();


  Future<dynamic> getMatchedUserCount(dynamic data) async{
    dynamic response;
    await repo.getUserCount(data).then((value){
      debugPrint("Data ${value['allUsers']}");
      response = value['allUsers'];
    });
    debugPrint("The response is -> $response");
    return response;
  }

  List<dynamic> _matchedUserCount = [];
  List<dynamic> get matchedUserCount => _matchedUserCount;

  set matchedUserCount( List<dynamic> value) {
    _matchedUserCount = value;
    notifyListeners();
  }
}