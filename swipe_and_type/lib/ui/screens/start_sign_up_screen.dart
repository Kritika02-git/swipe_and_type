import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swipe_and_type/Utils/extensions.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../viewModel/authProviders.dart';
import '../../widgets/app_bar.dart';
import '../../widgets/gradient_text.dart';

class StartSignUpScreen extends StatelessWidget {
  const StartSignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarNew(showBackButton: false, preferredSize: Size.fromHeight(100.h)),
      body: SafeArea(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await authProviders().signInWithGoogle(context);
              },
              child: Row(children: [
                Text(
                  Strings.continueWithGoogle,
                  style: TextStyle(color: Colors.black, fontSize: 25.sp),
                ),
                GradientText(
                  Strings.google,
                  style: const TextStyle(fontSize: 25),
                  gradient: LinearGradient(colors: [
                    AppColor.googleLogoBlue,
                    AppColor.googleLogoRed,
                    AppColor.googleLogoYellow,
                    AppColor.googleLogoBlue,
                    AppColor.googleLogoGreen,
                    AppColor.googleLogoRed
                  ]),
                )
              ]).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              /*Text(
                Strings.continueWithGoogle,
                style: TextStyle(color: Colors.black, fontSize: 25.sp),
              ).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),*/
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.sp)),
                backgroundColor: Colors.white,
                elevation: 4,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            ElevatedButton(
              onPressed: () async {
                await authProviders().signInWithFacebook(context);
              },
              child: Text(
                Strings.continueWithFacebook,
                style: TextStyle(color: Colors.blueAccent, fontSize: 25.sp),
              ).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.sp)),
                backgroundColor: Colors.white,
                elevation: 4,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                    context, RouteConstants.signUpScreen);
              },
              child: Text(
                Strings.continueWithEmail,
                style: TextStyle(color: Colors.white, fontSize: 25.sp),
              ).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.sp)),
                backgroundColor: AppColor.signInButtonColor,
                elevation: 4,
              ),
            ),
            SizedBox(height: 230.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  Strings.alreadyHaveAnAccount,
                  style: TextStyle(color: Colors.black, fontSize: 18.sp),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, RouteConstants.signInScreen);
                  },
                  child: Text(
                    Strings.signIn,
                    style: TextStyle(
                        color: AppColor.appThemeDark, fontSize: 18.sp),
                  ),
                )
              ],
            )
          ],
        ).applyPadding(left: 45.w, right: 45.w, top: 290.h),
      ),
    );
  }
}
