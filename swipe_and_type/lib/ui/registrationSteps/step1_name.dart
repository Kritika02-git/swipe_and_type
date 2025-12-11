import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../../Utils/Resources/resource.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../Utils/validator/text_field_validation.dart';
import '../../routes/app_route_constant.dart';
import '../../widgets/app_bar.dart';

class Step1Name extends StatelessWidget {
   Step1Name({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser;
    if(uid !=null){
      fetchUser(uid, context);
    }
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    AutovalidateMode? autovalidateMode;
    //TextEditingController usernameController = TextEditingController();
    return Consumer<userProfileProvider>(
  builder: (context, provider, child) {
    /*if(provider.ownProfileDataObject.status == Status.LOADING){
      return Scaffold(
        body: Center(
          child:
          Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
        ),
      );
    }
    else {*/
      return Scaffold(
        appBar: AppBarNew(
          showBackButton: false, isStep1: true, leftPadding: 47.w,),
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          child: SafeArea(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StepProgressIndicator(
                    totalSteps: 7,
                    currentStep: 1,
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
                    Strings.welcome,
                    style: GoogleFonts.robotoSlab(fontSize: 35.sp,
                        color: Colors.black),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text(
                    Strings.letsGetAcquainted,
                    style: GoogleFonts.robotoSlab(fontSize: 35.sp,
                        color: Colors.black),
                  ),
                  //SizedBox(height: 5.h,),
                  Text(
                    Strings.whatUsernameDoYouPrefer,
                    style: GoogleFonts.robotoSlab(fontSize: 35.sp,
                        color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  SizedBox(
                    width: 370.w,
                    height: 70.h,
                    child: TextFormField(
                      style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                      textAlign: TextAlign.left,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderSide: BorderSide(width: 2),
                              borderRadius: BorderRadius.circular(10.sp)),
                          label: Text(
                            Strings.username,
                            style: GoogleFonts.robotoSlab(
                                color: Colors.black, fontSize: 20.sp),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: AppColor.signInButtonColor),
                              borderRadius: BorderRadius.circular(10.sp)),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: AppColor.signInButtonColor),
                              borderRadius: BorderRadius.circular(10.sp)),
                          /*contentPadding: EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 10.0),*/
                          helperText: " ",
                          isDense: true),
                      controller: provider.usernameController,
                      keyboardType: TextInputType.text,
                      autovalidateMode: autovalidateMode,
                      validator: (value) =>
                          validator(value ?? '', ValidationFor.username),
                      maxLines: 1,
                      inputFormatters: [
                        FilteringTextInputFormatter.singleLineFormatter
                      ],
                    ),
                  ).applyPadding(top: 5.h),
                  SizedBox(
                    height: 330.h,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState != null &&
                          formKey.currentState!.validate()) {
                        List<bool> onboarding = [
                          true,
                          false,
                          false,
                          false,
                          false,
                          false,
                          false,
                          false
                        ];
                        var uid = FirebaseAuth.instance.currentUser!;
                        FirebaseFirestore.instance.collection('users').doc(
                            uid.uid).update({
                          'username': provider.usernameController.text,
                          'onboarding': onboarding
                        });
                        Navigator.pushNamed(context, RouteConstants.step2Gender,
                            arguments: {'isFromSplash': false});
                      } else {
                        Fluttertoast.showToast(msg: Strings.invalidUsername);
                        return;
                      }
                    },
                    child: Text(
                      Strings.continueWord1,
                      style: GoogleFonts.robotoSlab(
                          color: Colors.white, fontSize: 25.sp),
                    ).applyPadding(top: 10.h,
                        bottom: 10.h,
                        left: 20.w,
                        right: 5.w),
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
        ),
      );
    }
  //},
);
  }

  Future<void> fetchUser(uid, BuildContext context) async {
    await context.read<userProfileProvider>().getUserData(uid);

  }
}
