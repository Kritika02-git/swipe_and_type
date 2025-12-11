import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:mutex/mutex.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/cardSwipeProvider.dart';
import 'package:swipe_and_type/viewModel/chatScreenProvider.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/images.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  late ChatScreenProvider provider;
  bool isLoading = false;
  final Mutex _mutex = Mutex();
  List<DocumentSnapshot> document = [];

  @override
  void initState() {
    super.initState();
    var uid = FirebaseAuth.instance.currentUser;
    provider = context.read<ChatScreenProvider>();
    getMatchedUsersCountAndData(uid);
    //getMatchedUserData();

  }



  @override
  Widget build(BuildContext context) {
    return isLoading ? Scaffold(
      body: Center(
        child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
      ),
    ) : Scaffold(
        appBar: AppBarNew(
          fontSize: 55.sp,
          preferredSize: Size.fromHeight(100.h),
          systemOverlayStyle:
              SystemUiOverlayStyle(statusBarColor: AppColor.appThemeLight),
          showBackButton: true,
        ),
        body: Consumer<ChatScreenProvider>(
          builder: (context, chatProvider, child) {
            return Container(
              child: Column(
                children: [
                  Text(
                    "Your matches (${provider.matchedUserCount[0][0]})",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.robotoSlab(
                      color: AppColor.colorPalatteGenerated,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      //fontStyle: FontStyle.italic
                    ),
                  ).applyPadding(left: 15.w),
                  //SingleChildScrollView(scrollDirection: Axis.horizontal, child: CircleAvatar(child: Image.network(provider.matchedImages[0]),) ,)
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundImage: Image.asset(
                        ImageAsset.chat,
                        height: 30.h,
                      ).image,
                    ),
                    title: Text(
                      "John Doe",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "Message",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      "12:30 PM",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                    onTap: () {
                      // Handle tile tap
                    },
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundImage: Image.asset(
                        ImageAsset.chat,
                        height: 30.h,
                      ).image,
                    ),
                    title: Text(
                      "John Doe",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "Message",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      "12:30 PM",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                    onTap: () {
                      // Handle tile tap
                    },
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
                ],
              ),
            );
          },
        ));
  }

  Future<void> getMatchedUsersCountAndData(uid) async {
    setState(() {
      isLoading = true;
    });

    await provider.getMatchedUserCount({
      "userId": "${uid.uid}"
    }).then((_) async {
      provider.matchedUserCount = _; // Assuming the result is assigned here

      List<Future<void>> futures = [];
      debugPrint("${provider.matchedUserCount[0][0].toString()} Important check");
      dynamic len = int.tryParse(provider.matchedUserCount[0][0]);
      debugPrint("${len.toString()} Important check");

      for (int i = 0; i < len!; i++) {
        futures.add(fetchDocument(provider.matchedUserCount[0][i]));
      }

      await Future.wait(futures);
      debugPrint("${futures.toString()} Important check");
    }).catchError((error) {
      debugPrint("Error: $error");
    }).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  Future<void> fetchDocument(String id) async {
    FirebaseFirestore instance = await FirebaseFirestore.instance;
    final snapshot = await instance.collection('users').doc(id).get();
    await _mutex.acquire();
    try {
      document.add(snapshot);
    } finally {
      _mutex.release();
    }
  }


/*  Future<void> getMatchedUsersCount(uid) async{
    setState(() {
      isLoading = true;
    });
    provider.matchedUserCount = await provider.getMatchedUserCount({
      "userId": "${uid.uid}"
    });
    setState(() {
      isLoading = false;
    });
  }

  Future<List> getMatchedUserData () async{
    List<Future<void>> futures = [];
    debugPrint("${provider.matchedUserCount[0][0].toString()} Important check");
    dynamic len = int.tryParse(provider.matchedUserCount[0][0]);
    debugPrint("${len.toString()} Important check");
    for (int i = 0; i < len!; i++) {
      futures.add(fetchDocument(provider.matchedUserCount[0][i]));
    }

    await Future.wait(futures);
    debugPrint("${futures.toString()} Important check");
    return futures;
  }

  Future<void> fetchDocument(String id) async {
    FirebaseFirestore instance = await FirebaseFirestore.instance;
    final snapshot = await instance.collection('users').doc(id).get();
    await _mutex.acquire();
    try {
      document.add(snapshot);
    } finally {
      _mutex.release();
    }
  }*/

  //Future<void> fetchDocument(nearbyUser, nearbyUser2) {}
}
