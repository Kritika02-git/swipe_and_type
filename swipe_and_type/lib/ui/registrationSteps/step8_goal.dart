import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../widgets/app_bar.dart';

class Step8Goal extends StatelessWidget {
  const Step8Goal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarNew(),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              StepProgressIndicator(
                totalSteps: 11,
                currentStep: 8,
                size: 8,
                padding: 0,
                selectedColor: AppColor.appThemeMain,
                unselectedColor: Colors.grey,
                roundedEdges: Radius.circular(10),
                selectedGradientColor: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColor.signInButtonColor, AppColor.signInButtonColor],
                ),
                unselectedGradientColor: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.grey, Colors.white70],
                ),
              ).applyPadding(left: 15.w, right: 15.w),
              SizedBox(
                height: 30.h,
              ),
              //SizedBox(height: 5.h,),
              Text(
                Strings.whatKindOfRelationshipAreYouSeeking,
                style: GoogleFonts.robotoSlab(fontSize: 35.sp,color: Colors.black),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 25.h,
              ),
              Wrap(
                spacing: 10.w, // Adjust spacing between containers
                children: [
                  // Add your clickable containers here
                  // Example:
                  GestureDetector(
                    onTap: () {
                      // Handle the selection (e.g., update state or navigate)
                    },
                    child: Container(
                      width: 100.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Colors.white, // Customize the color
                        borderRadius: BorderRadius.circular(10.sp),
                      ),
                      child: Center(
                        child: Text(
                          'Casual', // Customize the label
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  // Add more containers for other relationship types
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, RouteConstants.step9Dealbreakers);
                },
                child: Text(
                  Strings.continueWord1,
                  style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 25.sp),
                ).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 5.w),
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
}
