import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/splashScreenProvider.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    splashScreenProvider splashProvider = splashScreenProvider();
    return SafeArea(
      child: Consumer<splashScreenProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /* provider.currentIndex == 2 ? Text(
                  Strings.slogan,
                  style: TextStyle(
                      fontSize: 30.sp,
                      color: AppColor.appThemeMiddle,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto'),
                  textAlign: TextAlign.center,
                ) :provider.currentIndex == 1 ? Text(
                  Strings.expressImpressSuccess,
                  style: TextStyle(
                      fontSize: 30.sp,
                      color: AppColor.appThemeMiddle,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto'),
                  textAlign: TextAlign.center,
                ) :  Text(
                  Strings.datingReimagined,
                  style: TextStyle(
                      fontSize: 30.sp,
                      color: AppColor.appThemeMiddle,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto'),
                  textAlign: TextAlign.center,
                ),*/
                Consumer<splashScreenProvider>(
                  builder: (context, provider, child) {
                    return FlutterCarousel(
                        items: [
                          Container(
                            width: MediaQuery.of(context).size.width + 100.w,
                            child: Column(
                              children: [
                                SizedBox(height: 180.h),
                                Text(
                                  Strings.datingReimagined,
                                  style: TextStyle(
                                      fontSize: 40.sp,
                                      color: AppColor.appThemeMiddle,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Roboto'),
                                  textAlign: TextAlign.center,
                                ),
                                Lottie.asset(LottieFile.welcome1Swipe,
                                    width: 330.w, height: 350.h),
                                Text(
                                  Strings.swipe,
                                  style: GoogleFonts.almendra(
                                    color: AppColor.welcomeTextColor,
                                    fontSize: 35.sp,
                                  ) /*TextStyle(
                              color: AppColor.welcomeTextColor,
                              fontSize: 40.sp,
                              fontFamily: 'Montserrat')*/
                                  ,
                                )
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              SizedBox(height: 150.h),
                              Container(
                                width: 300.w,
                                child: Text(
                                  Strings.expressImpressSuccess,
                                  style: TextStyle(
                                      fontSize: 40.sp,
                                      color: AppColor.appThemeMiddle,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Roboto'),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Lottie.asset(LottieFile.welcome2,
                                  width: 280.w, height: 350.h),
                              Text(
                                Strings.type,
                                style: GoogleFonts.almendra(
                                  color: AppColor.welcomeTextColor,
                                  fontSize: 35.sp,
                                ) /*TextStyle(
                            color: AppColor.welcomeTextColor,
                            fontSize: 40.sp,
                            fontFamily: 'Montserrat')*/
                                ,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              SizedBox(height: 150.h),
                              Container(
                                width: 300.w,
                                child: Text(
                                  Strings.slogan,
                                  style: TextStyle(
                                      fontSize: 35.sp,
                                      color: AppColor.appThemeMiddle,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Roboto'),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Lottie.asset(LottieFile.welcome3,
                                  width: 280.w, height: 350.h),
                              Text(
                                Strings.match,
                                style: GoogleFonts.almendra(
                                  color: AppColor.welcomeTextColor,
                                  fontSize: 40.sp,
                                ) /*TextStyle(
                            color: AppColor.welcomeTextColor,
                            fontSize: 40.sp,
                            fontFamily: 'Montserrat')*/
                                ,
                              )
                            ],
                          )
                        ],
                        options: FlutterCarouselOptions(
                            onPageChanged: (index, f) {
                              provider.currentIndex = index;
                            },
                            height: 700.h,
                            autoPlay: false,
                            enableInfiniteScroll: true,
                            allowImplicitScrolling: true,
                            showIndicator: true,
                            autoPlayInterval: Duration(seconds: 3),
                            slideIndicator: CircularSlideIndicator(
                              slideIndicatorOptions: SlideIndicatorOptions(
                                  indicatorBorderColor:
                                      AppColor.colorPalatteGenerated,
                                  currentIndicatorColor:
                                      AppColor.colorPalatteGenerated,
                                  padding: EdgeInsets.only(top: 15.h)),
                            )));
                  },
                ),
                SizedBox(height: 60.h),
                provider.currentIndex == 2
                    ? ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                              context,
                              RouteConstants.startSignUpScreen,
                              (Route<dynamic> route) => false);
                        },
                        child: Text(
                          Strings.getStarted,
                          style:
                              TextStyle(color: Colors.white, fontSize: 20.sp),
                        ).applyPadding(
                            top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.sp)),
                          backgroundColor: AppColor.signUpButtonColor,
                          elevation: 4,
                        ),
                      )
                    : Spacer(),
                /*SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  Strings.alreadyHaveAnAccount,
                  style: TextStyle(fontSize: 15.sp,color: AppColor.signInButtonColor,),
                ),
                InkWell(
                    child: Text(
                  Strings.hopBackIn,
                  style: TextStyle(
                      fontSize: 15.sp,
                      decoration: TextDecoration.underline,
                      color: AppColor.signInButtonColor,
                      decorationColor: AppColor.signInButtonColor),
                ))
              ],
            ),*/
              ],
            ),
          );
        },
      ),
    );
  }
}
