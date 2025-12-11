import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/interestsProvider.dart';

import '../../Utils/Resources/resource.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';

class Step6Interests extends StatefulWidget {
  const Step6Interests({Key? key}) : super(key: key);

  @override
  State<Step6Interests> createState() => _Step6InterestsState();
}

class _Step6InterestsState extends State<Step6Interests> {
  late var interests;
  Color backgroundColor = Colors.white;
  List<dynamic> selectedInterest = [];
  bool isSelected = false;
  Color labelColor = Colors.white;
/*  userProfileProvider dataClass = userProfileProvider();
  InterestsProvider interestsClass = InterestsProvider();*/

  @override
  void initState() {
    super.initState();
    var uid = FirebaseAuth.instance.currentUser;
    /*if (uid != null) {
      fetchUser(uid);
    }*/
    getInterestsList(uid);
    //getInterestsList();
  }

  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute
        .of(context)
        ?.settings
        .arguments ??
        <String, dynamic>{}) as Map;
    bool showBackButton = !arguments['isFromSplash'];
    return Consumer2<userProfileProvider, InterestsProvider>(
      builder: (context, provider, interestsProvider, child) {
        if(interestsProvider.interestsDataObject.status == Status.LOADING){
          return Scaffold(
            body: Center(
              child:
              Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
            ),
          );
        }
        else {
          return Scaffold(
            appBar: AppBarNew(
              showBackButton: showBackButton,
              fontSize: 47.sp,
              leftPadding: 47.w,
            ),
            resizeToAvoidBottomInset: true,
            body: /*FutureBuilder(
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child:
                  Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
            );
          } else if (snapshot.hasData) {
            var data = snapshot.data?.docs[0].data();
            */ /*Map<String, List<String>> interests = {
              'Interests': List<String>.from(data?['Interests'] ?? []),
              // Add other keys as needed
            };*/ /*
            */ /*interests = data!['Interests'];
            debugPrint("Hello $interests");*/ /*
            return*/ SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StepProgressIndicator(
                      totalSteps: 7,
                      currentStep: 6,
                      size: 14,
                      padding: 0,
                      selectedColor: AppColor.appThemeMain,
                      unselectedColor: Colors.grey,
                      roundedEdges: Radius.circular(10),
                      selectedGradientColor: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColor.signInButtonColor,
                          AppColor.signInButtonColor
                        ],
                      ),
                      unselectedGradientColor: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.grey, Colors.grey],
                      ),
                    ).applyPadding(left: 15.w, right: 15.w, top: 25.h),
                    SizedBox(
                      height: 30.h,
                    ),
                    //SizedBox(height: 5.h,),
                    Text(
                      Strings.letsFindCommonGround,
                      style: GoogleFonts.robotoSlab(
                          fontSize: 35.sp, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    /*Wrap(
                        children: interests
                            .map<Widget>((item) => InkWell(
                                  onTap: () {
                                    setState(() {
                                      isSelected = item == selectedInterest;
                                      */ /*backgroundColor = backgroundColor == Colors.white ?  AppColor.appThemeDark : Colors.white;
                              debugPrint("Qwe $backgroundColor");*/ /*
                                      selectedInterest = item;
                                    });
                                  },
                                  child: Container(
                                    child: Text(item).applyPadding(
                                        left: 10.w,
                                        right: 10.w,
                                        top: 10.h,
                                        bottom: 10.h),
                                    decoration: BoxDecoration(
                                        color: isSelected
                                            ? backgroundColor == Colors.white
                                                ? AppColor.appThemeDark
                                                : Colors.white
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border(
                                            right: BorderSide(width: 1),
                                            left: BorderSide(width: 1),
                                            bottom: BorderSide(width: 1),
                                            top: BorderSide(width: 1))),
                                  ).applyPadding(
                                      top: 10.h,
                                      bottom: 10.h,
                                      right: 10.w,
                                      left: 10.w),
                                ))
                            .toList()),*/
                    StatefulBuilder(
                      builder: (BuildContext context,
                          void Function(void Function()) setState) {
                        return Wrap(
                          children: interestsProvider.interests
                              .map<Widget>((filterChip) =>
                              FilterChip(
                                showCheckmark: false,
                                shape: StadiumBorder(),
                                label: Text(
                                  filterChip['name'],
                                ),
                                labelStyle: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: filterChip['isSelected'] == true
                                      ? Colors.white
                                      : Colors.black,
                                  fontSize: 18.sp,
                                ),
                                backgroundColor: Colors.white,
                                onSelected: (isSelected,) {
                                  /*interests.map((otherChip){
                          otherChip[isSelected] = true;
                        });*/
                                  if (provider.selectedInterest
                                      .contains(filterChip['name'])) {} else {
                                    if (provider.selectedInterest.length >=
                                        5) {
                                      Fluttertoast.showToast(
                                          msg: Strings
                                              .only5SelectionsAllowed);
                                      return;
                                    }
                                  }
                                  setState(() {
                                    filterChip['isSelected'] =
                                    !filterChip['isSelected'];
                                  });
                                  provider.selectedInterest
                                      .contains(filterChip['name'])
                                      ? provider.selectedInterest
                                      .remove(filterChip['name'])
                                      : provider.selectedInterest
                                      .add(filterChip['name']);
                                },

                                selected: filterChip['isSelected'],
                                //checkmarkColor: filterChip.color,
                                selectedColor: AppColor.appThemeDark,
                                checkmarkColor: Colors.white,
                              ).applyPadding(
                                  top: 5.h,
                                  bottom: 5.h,
                                  right: 5.w,
                                  left: 5.w))
                              .toList(),
                        );
                      },
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (provider.selectedInterest.isNotEmpty) {
                          List<bool> onboarding = [
                            true,
                            true,
                            true,
                            true,
                            true,
                            true,
                            false,
                            false
                          ];
                          var uid = FirebaseAuth.instance.currentUser!;
                          FirebaseFirestore.instance
                              .collection('users')
                              .doc(uid.uid)
                              .update({
                            'Passion': provider.selectedInterest,
                            'onboarding': onboarding
                          });
                          Navigator.pushNamed(
                              context, RouteConstants.step7PreferredGender,
                              arguments: {'isFromSplash': false});
                        } else {
                          Fluttertoast.showToast(
                              msg: Strings.weNeedThisInfoToMakeYourProfile);
                        }
                      },
                      child: Text(
                        Strings.continueWord1,
                        style: GoogleFonts.robotoSlab(
                            color: Colors.white, fontSize: 25.sp),
                      ).applyPadding(
                          top: 10.h, bottom: 10.h, left: 20.w, right: 5.w),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.sp)),
                        backgroundColor: AppColor.colorPalatteGenerated,
                        elevation: 4,
                        alignment: Alignment.center,
                      ),
                    ),
                  ],
                ).applyPadding(left: 10.w, right: 10.w),
              ),
            ),
            /*} else {
            return Scaffold();
          }
        },
        future: FirebaseFirestore.instance.collection('InterestsList').get(),
      ),*/
          );
        }
      },
    );
  }

  /*Future<void> fetchUser(uid) async {
    final provider = context.read<userProfileProvider>();
    await provider.getUserData(uid);
  }*/

  Future<void> getInterestsList(uid) async {

    final interestsProvider = context.read<InterestsProvider>();
    await interestsProvider.getAllInterests();
    if(uid!= null){
      final provider = context.read<userProfileProvider>();
      await provider.getUserData(uid);
      if(provider.selectedInterest != []) {
        var i;
        for (var value in interestsProvider.interests) {
          if (provider.selectedInterest.contains(value['name'])) {
            value['isSelected'] = true;
          }
        }
      }
      debugPrint("final list ${interestsProvider.interests}");
    }

    return null;
  }

/*  void setSelectedInterest() {

  }*/
/*  Future<void> getInterestsList() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection('InterestsList').get();
    var doc = querySnapshot.docs[0];
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    List<dynamic> interest = data['Interests'];
    interests = interest;
    debugPrint("${interests.toString()} hello");
  }*/
}
