import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../Utils/constants/colors.dart';
import '../Utils/constants/strings.dart';
import '../routes/app_route_constant.dart';
import '../viewModel/authProviders.dart';

class SliderView extends StatelessWidget {
  final Function(String)? onItemClick;

  SliderView({Key? key, this.onItemClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        return Container(
          width: 330.w,
          color: Colors.white,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
            child: ListView(
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: Image.network(provider.image ?? "").image,
                          fit: BoxFit.fitWidth)),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 20.h,
                      ),
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaY: 5.0, sigmaX: 5.0),
                        child: CircleAvatar(
                          radius: 50.sp,
                          backgroundColor: AppColor.welcomeTextColor,
                          child: CircleAvatar(
                            radius: 45.sp,
                            backgroundImage:
                                Image.network(provider.image ?? "").image,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 170.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(5.sp),
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: Text(
                          provider.usernameController.text,
                          //textAlign: TextAlign.center,
                          style: GoogleFonts.robotoSlab(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 30.sp,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                    ],
                  ),
                ),
                /*Divider(
                  color: Colors.grey,
                ),*/
                SizedBox(
                  height: 40.h,
                ),
                InkWell(
                  highlightColor: AppColor.appThemeDark,
                  splashColor:AppColor.appThemeDark ,
                  onTap: () {
                    Navigator.pushNamed(context, RouteConstants.profileViewer);
                  },
                  child: Row(
                    children: [
                       Icon(Icons.person),
                      SizedBox(width: 15.w,),
                      Text(
                        Strings.profile,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.robotoSlab(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 25.sp,
                        ),
                      ),
                    ],
                  ).applyPadding(left: 10.w),
                ).applyPadding(left: 12.w),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  children: [
                    IconButton(onPressed: () {}, icon: Icon(Icons.moving)),
                    Text(
                      Strings.activity,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.robotoSlab(
                        color: Colors.black,
                        //fontWeight: FontWeight.bold,
                        fontSize: 25.sp,
                      ),
                    ),
                  ],
                ).applyPadding(left: 10.w),
                SizedBox(
                  height: 15.h,
                ),
                InkWell(
                  highlightColor: AppColor.appThemeDark,
                  splashColor:AppColor.appThemeDark ,
                  onTap: () {
                    Navigator.pushNamed(context, RouteConstants.settings);
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.settings,
                        color: provider.clickColor,
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Text(
                        Strings.settings,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.robotoSlab(
                          color: provider.clickColor,
                          //fontWeight: FontWeight.bold,
                          fontSize: 25.sp,
                        ),
                      ),
                    ],
                  ).applyPadding(left: 10.w),
                ).applyPadding(left: 12.w),
                SizedBox(
                  height: 18.h,
                ),
                Row(
                  children: [
                    IconButton(
                        onPressed: () async {
                          context.read<userProfileProvider>().resetState();
                          await authProviders().signOut();
                          Navigator.pushNamedAndRemoveUntil(
                              context,
                              RouteConstants.signInScreen,
                              (Route<dynamic> route) => false);
                        },
                        icon: Icon(Icons.logout)),
                    GestureDetector(
                      onTap: () async {
                        context.read<userProfileProvider>().resetState();
                        await authProviders().signOut();
                        Navigator.pushNamedAndRemoveUntil(
                            context,
                            RouteConstants.signInScreen,
                            (Route<dynamic> route) => false);
                      },
                      child: Text(
                        Strings.logout,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.robotoSlab(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 25.sp,
                        ),
                      ),
                    ),
                  ],
                ).applyPadding(left: 14.w),
                SizedBox(
                  height: 310.h,
                ),
                Divider(
                  color: Colors.grey,
                ),
                Row(
                  children: [
                    IconButton(onPressed: () {}, icon: Icon(Icons.share)),
                    Text(
                      Strings.tellAFriend,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.robotoSlab(
                        color: Colors.black,
                        //fontWeight: FontWeight.bold,
                        fontSize: 25.sp,
                      ),
                    ),
                  ],
                ).applyPadding(left: 10.w),
                SizedBox(
                  height: 1.h,
                ),
                Row(
                  children: [
                    IconButton(
                        onPressed: () {}, icon: Icon(Icons.question_mark)),
                    Text(
                      Strings.helpAndFeedback,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.robotoSlab(
                        color: Colors.black,
                        //fontWeight: FontWeight.bold,
                        fontSize: 25.sp,
                      ),
                    ),
                  ],
                ).applyPadding(left: 10.w),
              ],
            ),
          ),
        );
      },
    );
  }
}
