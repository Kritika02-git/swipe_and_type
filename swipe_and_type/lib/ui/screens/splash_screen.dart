import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/ui/screens/welcome_screen.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../routes/app_route_constant.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var uid = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    check();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appThemeLight,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(LottieFile.splash,
                repeat: false,
                backgroundLoading: false,
                frameRate: FrameRate(10))
          ],
        ),
      ),
    );
  }

  void check() async {
    Timer(Duration(seconds: 3), () async {
      if (uid != null) {
        var myData = await userProfileProvider().getUserData(uid);
        debugPrint(myData.data().toString());
        //List<dynamic> onboarding = [false, false, false, false, false, false, false];
        List<dynamic> onboardingBackend = myData['onboarding'];
        debugPrint('onboarding ${myData['onboarding']}');
        if (onboardingBackend[0] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step1Name, (Route<dynamic> route) => false);
        } else if (onboardingBackend[1] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step2Gender, arguments: {'isFromSplash': true}, (Route<dynamic> route) => false);
        } else if (onboardingBackend[2] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step3Birthday,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else if (onboardingBackend[3] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step4Height,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else if (onboardingBackend[4] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step5Bio,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else if (onboardingBackend[5] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step6Interests,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else if (onboardingBackend[6] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step7PreferredGender,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else if (onboardingBackend[7] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step7PreferredGender,arguments: {'isFromSplash': true},(Route<dynamic> route) => false);
        } else {
          //debugPrint("Check $uid");
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.homeScreenFromDrawer, (Route<dynamic> route) => false);
        }
      } else {
        Navigator.of(context)
            .pushNamedAndRemoveUntil(RouteConstants.welcomeScreen, (Route<dynamic> route) => false);
      }
    });
  }
}
