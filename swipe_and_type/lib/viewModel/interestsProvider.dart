import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../api/api_calling/api_response.dart';
import '../api/dataModel/interestsDataModal.dart';

class InterestsProvider extends ChangeNotifier {
  ApiResponse<InterestsDataModal> interestsDataObject = ApiResponse.loading();
  var interests;


  Future<QueryDocumentSnapshot<Map<String, dynamic>>> getAllInterests() async {
    interestsDataObject = ApiResponse.loading();
    var myData;
    var snapshot = await FirebaseFirestore.instance
        .collection('InterestsList')
        .get()
        .then((value) async {
      myData = value.docs[0];
      await setInterestsList(ApiResponse.completed(
          InterestsDataModal(interests: myData['Interests'])));
    });
    //myData = snapshot.docs[0].data();
    return myData;
  }

  setInterestsList(ApiResponse<InterestsDataModal> response) {
    interestsDataObject = response;
    if (response.data?.interests != null) {
      interests = response.data?.interests;
    }
    notifyListeners();
  }
}
