import 'package:another_xlider/another_xlider.dart';
import 'package:another_xlider/models/handler.dart';
import 'package:another_xlider/models/hatch_mark.dart';
import 'package:another_xlider/models/tooltip/tooltip.dart';
import 'package:another_xlider/models/tooltip/tooltip_box.dart';
import 'package:another_xlider/models/tooltip/tooltip_position_offset.dart';
import 'package:another_xlider/models/trackbar.dart';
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

class Step4Height extends StatelessWidget {
  Step4Height({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser;
    if (uid != null) {
      fetchUser(uid, context);
    }
    double sliderValue = 0;
    final arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    bool showBackButton = !arguments['isFromSplash'];
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        if (provider.ownProfileDataObject.status == Status.LOADING) {
          return Scaffold(
            body: Center(
              child:
                  Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
            ),
          );
        } else {
          return Scaffold(
            appBar: AppBarNew(
              showBackButton: showBackButton,
              fontSize: 47.sp,
              leftPadding: 47.w,
            ),
            resizeToAvoidBottomInset: false,
            body: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: SafeArea(
                child: Column(
                  children: [
                    StepProgressIndicator(
                      totalSteps: 7,
                      currentStep: 4,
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
                      Strings.howTallAreYou,
                      style: GoogleFonts.robotoSlab(fontSize: 35.sp),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Container(
                      height: 539.h,
                      child: FlutterSlider(
                        tooltip: FlutterSliderTooltip(
                            rightSuffix: Text(
                              Strings.cm,
                              style: GoogleFonts.robotoSlab(
                                  color: Colors.grey, fontSize: 23.sp),
                            ),
                            textStyle: GoogleFonts.robotoSlab(
                                color: Colors.grey, fontSize: 23.sp),
                            alwaysShowTooltip: true,
                            boxStyle: FlutterSliderTooltipBox(
                                decoration: BoxDecoration(
                              color: Colors.transparent,
                            )),
                            positionOffset: FlutterSliderTooltipPositionOffset(
                                left: 160.w, top: 10.h)),
                        onDragCompleted:
                            (handlerIndex, lowerValue, upperValue) {
                          debugPrint("lowerValue $lowerValue");
                          provider.sliderValue = lowerValue.toInt();
                        },
                        rtl: true,
                        handler: FlutterSliderHandler(
                          child: Icon(Icons.adjust),
                        ),
                        values: [provider.sliderValue.toDouble()],
                        min: 0,
                        max: 220,
                        axis: Axis.vertical,
                        hatchMark: FlutterSliderHatchMark(
                          displayLines: true,
                          //density: 2,
                          linesDistanceFromTrackBar: 5.w,
                        ),
                        trackBar: FlutterSliderTrackBar(
                          inactiveTrackBar: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black12,
                            border: Border.all(width: 3, color: Colors.blue),
                          ),
                          activeTrackBar: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: AppColor.signInButtonColor),
                        ),
                      ),
                    ),
                    Text(
                      Strings.inCm,
                      style: GoogleFonts.robotoSlab(
                          color: Colors.grey, fontSize: 20.sp),
                    ).applyPadding(bottom: 5.w),
                    ElevatedButton(
                      onPressed: () {
                        if (provider.sliderValue == 0) {
                          Fluttertoast.showToast(
                              msg: Strings.pleaseSelectYourHeight);
                        } else if (provider.sliderValue < 120) {
                          Fluttertoast.showToast(
                              msg: Strings.heightTooSmallPleaseRecheck);
                        } else {
                          List<bool> onboarding = [
                            true,
                            true,
                            true,
                            true,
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
                            'height': provider.sliderValue.toInt(),
                            'onboarding': onboarding
                          });
                          Navigator.pushNamed(context, RouteConstants.step5Bio,
                              arguments: {'isFromSplash': false});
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
          );
        }
      },
    );
  }

  Future<void> fetchUser(uid, BuildContext context) async {
    final provider = await context.read<userProfileProvider>().getUserData(uid);
    //sliderValue =provider.sl
  }
}
