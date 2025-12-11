import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/authProviders.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(Strings.youAreSuccessfullySignedIn),
            ElevatedButton(
              onPressed: () async {
                await authProviders().signOut();
                Navigator.pushNamed(context, RouteConstants.signInScreen);
              },
              child: Text(
                Strings.signOut,
                style: TextStyle(color: Colors.black, fontSize: 25.sp),
              ).applyPadding(top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.sp)),
                backgroundColor: AppColor.signUpButtonColor,
                elevation: 4,
                alignment: Alignment.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
