import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';

import '../../Utils/Resources/resource.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';

class Step2Gender extends StatefulWidget {
  const Step2Gender({Key? key}) : super(key: key);

  @override
  State<Step2Gender> createState() => _Step2GenderState();
}

class _Step2GenderState extends State<Step2Gender> {

  var uid = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    super.initState();
    if(uid !=null){
      fetchUser(uid);
    }
  }
  String _selectedGender = '';
  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{}) as Map;
    bool showBackButton = !arguments['isFromSplash'];
    return Consumer<userProfileProvider>(
  builder: (context, provider, child) {
    debugPrint("${provider.gender} fre");
    if(provider.ownProfileDataObject.status == Status.LOADING){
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
          showBackButton: showBackButton, fontSize: 47.sp, leftPadding: 47.w,),
        resizeToAvoidBottomInset: false,
        body: /* FutureBuilder(
        future: FirebaseFirestore.instance
            .collection('users')
            .where(FieldPath.documentId, isEqualTo: uid?.uid)
            .get(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {return */SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: SafeArea(
            child: Column(
              children: [
                StepProgressIndicator(
                  totalSteps: 7,
                  currentStep: 2,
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
                Text(
                  Strings.gladToMeetYour,
                  style: GoogleFonts.robotoSlab(fontSize: 35.sp),
                ),
                SizedBox(
                  height: 5.h,
                ),
                //SizedBox(height: 5.h,),
                Text(
                  Strings.specifyYourGender,
                  style: GoogleFonts.robotoSlab(fontSize: 35.sp),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 25.h,
                ),
                RadioListTile(
                  selected: provider.gender == 'male',
                  title: Text(
                    Strings.male,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                  value: 'male',
                  groupValue: provider.gender,
                  onChanged: (value) {
                    setState(() {
                      provider.gender = value!;
                    });
                  },
                  /*title: InkWell(
                    onTap: () {
                      _selectedGender =
                          _selectedGender == 'male' ? 'null' : 'male';
                    },
                    child: Text(
                      Strings.male,
                      style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                    ),
                  ),*/
                ),
                RadioListTile(
                  selected: provider.gender == 'female',
                  title: Text(
                    Strings.female,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                  value: 'female',
                  groupValue: provider.gender,
                  onChanged: (value) {
                    setState(() {
                      provider.gender = value!;
                    });
                  },
                ),

                RadioListTile(
                  selected: provider.gender == 'nonbinary',
                  title: Text(
                    Strings.nonBinary,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                  value: 'nonbinary',
                  groupValue: provider.gender,
                  onChanged: (value) {
                    setState(() {
                      provider.gender = value!;
                    });
                  },
                ),
                RadioListTile(
                  selected: provider.gender == 'rathernotsay',
                  title: Text(
                    Strings.ratherNotSay,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                  value: 'rathernotsay',
                  groupValue: provider.gender,
                  onChanged: (value) {
                    setState(() {
                      provider.gender = value!;
                    });
                  },
                ),
                SizedBox(
                  height: 262.h,
                ),
                ElevatedButton(
                  onPressed: () {
                    if (provider.gender != '') {
                      List<bool> onboarding = [
                        true,
                        true,
                        false,
                        false,
                        false,
                        false,
                        false,
                        false
                      ];
                      var uid = FirebaseAuth.instance.currentUser!;
                      FirebaseFirestore.instance
                          .collection('users')
                          .doc(uid.uid)
                          .update({
                        'gender': provider.gender,
                        'onboarding': onboarding
                      });
                      Navigator.of(context)
                          .pushNamed(RouteConstants.step3Birthday,
                          arguments: {'isFromSplash': false});
                    } else {
                      Fluttertoast.showToast(
                          msg: Strings.pleaseSelectYourGender);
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
        /* },
      ),*/
      );
    }
  },
);
  }
  Future<void> fetchUser(uid) async {
    await context.read<userProfileProvider>().getUserData(uid);
    //await dataClass.getUserData(uid);
  }
}
