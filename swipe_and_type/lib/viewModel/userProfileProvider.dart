import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_and_type/functions/custom_functions.dart';

import '../Utils/constants/lottie.dart';
import '../api/api_calling/api_response.dart';
import '../api/dataModel/ownProfileDataModal.dart';

class userProfileProvider extends ChangeNotifier {
  ApiResponse<OwnProfileDataModal> ownProfileDataObject = ApiResponse.loading();
  TextEditingController usernameController = TextEditingController();
  String gender = '';
  TextEditingController selectedDate = TextEditingController();
  var sliderValue = 0;
  TextEditingController bioController = TextEditingController();
  List<dynamic> selectedInterest = [];
  List<dynamic> selectedGender = [];
  double latitude =0;
  double longitude =0;
  String userId='';
  String image ='https://th.bing.com/th/id/OIP.PoS7waY4-VeqgNuBSxVUogAAAA?rs=1&pid=ImgDetMain';
  List<dynamic>? idsLiked = [];
  List<dynamic>? idsSuperLiked = [];
  List<dynamic>? matchedUsers = [];
  Future<QueryDocumentSnapshot<Map<String, dynamic>>> getUserData(uid) async {
    ownProfileDataObject =ApiResponse.loading();
    //debugPrint('uid ${uid.uid}');
    var email = FirebaseAuth.instance.currentUser?.email!;
    //setOwnProfileList(ApiResponse.loading());
    //var cap = email?.capitalizeFirst;
    var myData;
    var snapshot = await FirebaseFirestore.instance
        .collection('users')
        .where(FieldPath.documentId, isEqualTo: uid.uid)
        .get()
        .then((value) async {
          print("API RESPONSE STARTED");
      myData = value.docs[0];
      await setOwnProfileList(ApiResponse.completed(OwnProfileDataModal(
        matchedUsers: myData['matched'],
        idsSuperLiked: myData['superLike'],
          idsLiked: myData["like"],
          gender: myData['gender'],
          height: myData['height'],
          imageUrl: myData['image_url'],
          age: myData['age'],
          Bio: myData['Bio'],
          dateOfBirth: myData['Date of Birth'],
          email: myData['email'],
          onboarding: myData['onboarding'],
          username: myData['username'],
          Passion: myData['Passion'],
          preferredGender: myData['preferredGender'], userId: myData['userId'], latitude: myData['latitude'].toDouble(), longitude: myData['longitude'].toDouble())));
    });
    //debugPrint('snapshot ${snapshot.docs}');
    print("API RESPONSE ENDED");
    print(myData['gender']);
    print(myData.toString());
    return myData;
  }

  setOwnProfileList(ApiResponse<OwnProfileDataModal> response) {
    debugPrint('respose ${response.status}');
    ownProfileDataObject = response;
      if (response.data?.gender != null && response.data?.gender != "") {
        gender = response.data?.gender ?? "";
      }
      if (response.data?.Bio != null && response.data?.Bio != "") {
        bioController.text = response.data?.Bio ?? "";
      }
      if (response.data?.username != null && response.data?.username != "") {
        debugPrint('Hello ${response.data?.username}');
        usernameController.text = response.data?.username ?? "";
      }
      if (response.data?.height != null && response.data?.height != 0) {
        sliderValue = response.data?.height.toInt() ?? 0;
      }
      if (response.data?.dateOfBirth != null &&
          response.data?.dateOfBirth != "") {
        selectedDate.text = response.data?.dateOfBirth ?? "";
      }
      if (response.data?.Passion != null && response.data?.Passion != []) {
        selectedInterest = response.data?.Passion ?? [];
      }
      if (response.data?.preferredGender != null &&
          response.data?.preferredGender != []) {
        selectedGender = response.data?.preferredGender ?? [];
    }
    if (response.data?.imageUrl != null && response.data?.imageUrl != "") {
      image = response.data?.imageUrl ?? "";
    }
    if (response.data?.userId != null && response.data?.userId != "") {
      userId = response.data?.userId ?? "";
    }
    if (response.data?.latitude != null && response.data?.latitude != "") {
      latitude = response.data?.latitude?.toDouble() ?? 0.toDouble() ;
    }
    if (response.data?.longitude != null && response.data?.longitude != "") {
      longitude = response.data?.longitude?.toDouble() ?? 0.toDouble();
    }
    if (response.data?.idsLiked != null && response.data?.idsLiked != []) {
      idsLiked = response.data?.idsLiked ?? [];
    }
    if (response.data?.idsSuperLiked != null && response.data?.idsSuperLiked != []) {
      idsSuperLiked = response.data?.idsSuperLiked ?? [];
    }
    if (response.data?.matchedUsers != null && response.data?.matchedUsers != []) {
      matchedUsers = response.data?.matchedUsers ?? [];
    }
    notifyListeners();
  }

  void resetState() {
    matchedUsers =[];
    idsSuperLiked = [];
    idsLiked =[];
    gender = '';
    userId ='';
    usernameController.clear();
    selectedDate.clear();
    sliderValue = 0;
    bioController.clear();
    selectedInterest = [];
    selectedGender = [];
    image ="https://th.bing.com/th/id/OIP.PoS7waY4-VeqgNuBSxVUogAAAA?rs=1&pid=ImgDetMain";
    notifyListeners();
  }

  Color _clickColor = Colors.black;
  Color get clickColor => _clickColor;

  set clickColor(Color value) {
    _clickColor = value;
    notifyListeners();
  }

  bool _isDrawerOpen1 = false;
  bool get isDrawerOpen1 => _isDrawerOpen1;

  set isDrawerOpen1(bool value) {
    _isDrawerOpen1 = value;
    notifyListeners();
  }

/*  List<String> _idsLiked = [];

  List<String> get idsLiked => _idsLiked;

  set idsLiked(List<String> value) {
    _idsLiked = value;
    notifyListeners();
  }

  List<String> _idsSuperLiked = [];

  List<String> get idsSuperLiked => _idsSuperLiked;

  set idsSuperLiked(List<String> value) {
    _idsSuperLiked = value;
    notifyListeners();
  }*/

}
