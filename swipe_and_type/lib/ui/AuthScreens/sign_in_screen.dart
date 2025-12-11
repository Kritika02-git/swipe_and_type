import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_and_type/Utils/constants/images.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/main.dart';
import 'package:swipe_and_type/routes/app_route_constant.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../Utils/validator/text_field_validation.dart';
import '../../viewModel/authProviders.dart';
import '../../viewModel/userProfileProvider.dart';
import '../inProgress/coming_soon.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  AutovalidateMode? autoValidateMode;
  bool passwordVisibility = true;

  final _auth = FirebaseAuth.instance;
  bool isLoading = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void navigateFunction(uid) async {
    var myData = await userProfileProvider().getUserData(uid);
    //List<dynamic> onboarding = [false, false, false, false, false, false, false];
    List<dynamic> onboardingBackend = myData['onboarding'];
    debugPrint('onboarding ${myData['onboarding']}');
    if (onboardingBackend[0] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context, RouteConstants.step1Name, (Route<dynamic> route) => false);
    } else if (onboardingBackend[1] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step2Gender,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[2] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step3Birthday,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[3] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step4Height,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[4] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step5Bio,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[5] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step6Interests,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[6] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step7PreferredGender,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else if (onboardingBackend[7] == false) {
      Navigator.pushNamedAndRemoveUntil(
          context,
          RouteConstants.step7PreferredGender,
          arguments: {'isFromSplash': true},
          (Route<dynamic> route) => false);
    } else {
      //debugPrint("Check $uid");
      Navigator.pushNamedAndRemoveUntil(context,
          RouteConstants.homeScreenFromDrawer, (Route<dynamic> route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(
              child:
                  Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
            )
          : SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Lottie.asset(LottieFile.signUpScreen,
                            height: 330.h, width: 430.w)
                        .applyPadding(top: 30.h),
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      Strings.signIn,
                      style: GoogleFonts.lato(
                          fontSize: 40.sp, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.left,
                    ).applyPadding(left: 30.w),
                    SizedBox(
                      height: 20.h,
                    ),
                    /*Text(
                Strings.email,
                style: GoogleFonts.lato(fontSize: 20.sp),
              ).applyPadding(left: 30.w),*/
                    SizedBox(
                      width: 370.w,
                      height: 70.h,
                      child: TextFormField(
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderSide: BorderSide(width: 2),
                                borderRadius: BorderRadius.circular(10.sp)),
                            label: Text(
                              Strings.email,
                              style:
                                  GoogleFonts.robotoSlab(color: Colors.black),
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.sp)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.sp)),
                            helperText: " ",
                            isDense: true),
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        autovalidateMode: autoValidateMode,
                        validator: (value) =>
                            validator(value ?? '', ValidationFor.email),
                        maxLines: 1,
                        inputFormatters: [
                          FilteringTextInputFormatter.singleLineFormatter
                        ],
                      ),
                    ).applyPadding(top: 5.h, left: 30.w),
                    /*Text(
                Strings.password,
                style: GoogleFonts.lato(fontSize: 20.sp),
              ).applyPadding(left: 30.w),*/
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      width: 370.w,
                      height: 70.h,
                      child: TextFormField(
                        obscureText: passwordVisibility ? true : false,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderSide: BorderSide(width: 2),
                                borderRadius: BorderRadius.circular(10.sp)),
                            label: Text(
                              Strings.password,
                              style:
                                  GoogleFonts.robotoSlab(color: Colors.black),
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.sp)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10.sp)),
                            /*contentPadding: EdgeInsets.symmetric(
                                      vertical: 10.0, horizontal: 10.0),*/
                            helperText: " ",
                            suffixIcon: IconButton(
                              icon: Icon(passwordVisibility
                                  ? Icons.visibility
                                  : Icons.visibility_off),
                              onPressed: () {
                                passwordVisibility = !passwordVisibility;
                                setState(() {});
                              },
                            ),
                            isDense: true),
                        controller: passwordController,
                        keyboardType: TextInputType.text,
                        autovalidateMode: autoValidateMode,
                        validator: (value) =>
                            validator(value ?? '', ValidationFor.password),
                        maxLines: 1,
                        inputFormatters: [
                          FilteringTextInputFormatter.singleLineFormatter
                        ],
                      ),
                    ).applyPadding(left: 30.w, top: 5.h),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ComingSoon()),
                        );
                      },
                      child: Text(
                        Strings.forgotPassword,
                        style: GoogleFonts.robotoSlab(color: Colors.black),
                        textAlign: TextAlign.right,
                      ).applyPadding(left: 280.w),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        setState(() {
                          autoValidateMode = AutovalidateMode.onUserInteraction;
                        });
                        if (formKey.currentState != null &&
                            formKey.currentState!.validate()) {
                        } else {
                          Fluttertoast.showToast(
                              msg: Strings.pleaseFillAllFieldsCorrectly);
                          return;
                        }
                        setState(() {});
                        try {
                          setState(() {
                            isLoading = true;
                          });
                          final user = await _auth.signInWithEmailAndPassword(
                              email: emailController.text,
                              password: passwordController.text);
                          debugPrint("Hello $user");
                          FirebaseFirestore.instance
                              .collection('users')
                              .doc(user.user?.uid)
                              .update({
                            'deviceToken': fcmToken
                          });
                          navigateFunction(FirebaseAuth.instance.currentUser);
                          //Navigator.pushNamed(context, RouteConstants.step1Name);
                        } catch (e) {
                          setState(() {
                            isLoading = false;
                          });
                          Fluttertoast.showToast(
                              msg: Strings.pleaseEnterValidCredentials);
                          debugPrint(e.toString());
                        }
                      },
                      child: Text(
                        Strings.signInButton,
                        style: GoogleFonts.robotoSlab(
                            color: Colors.white, fontSize: 25.sp),
                      ).applyPadding(
                          top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.sp)),
                        backgroundColor: AppColor.signUpButtonColor,
                        elevation: 4,
                        alignment: Alignment.center,
                      ),
                    ).applyPadding(left: 30.w),
                    Row(
                      children: [
                        Flexible(
                          child: Divider(
                            height: 80.h,
                            color: Colors.grey,
                            thickness: 1.h,
                            indent: 20,
                          ),
                        ),
                        Text(
                          Strings.or,
                          style: GoogleFonts.robotoSlab(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp),
                        ),
                        Flexible(
                          child: Divider(
                            height: 80.h,
                            color: Colors.grey,
                            endIndent: 20,
                            thickness: 1.h,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                            onTap: () async {
                              await authProviders().signInWithFacebook(context);
                            },
                            /* child: Container(
                        width: 75.w,
                        height: 45.h,
                        decoration: BoxDecoration(
                          border: Border(
                              right: BorderSide(width: 1.w, color: Colors.grey),
                              left: BorderSide(width: 1.w, color: Colors.grey),
                              top: BorderSide(width: 1.w, color: Colors.grey),
                              bottom:
                                  BorderSide(width: 1.w, color: Colors.grey)),
                          borderRadius: BorderRadius.circular(15.sp),
                        ),*/
                            child: Image.asset(
                              ImageAsset.fb,
                              width: MediaQuery.of(context).size.width * 0.08,
                            )
                            //),
                            ),
                        GestureDetector(
                            onTap: () async {
                              await authProviders().signInWithGoogle(context);
                            },
                            /*child: Container(
                        width: 75.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          border: Border(
                              right: BorderSide(width: 1.w, color: Colors.grey),
                              left: BorderSide(width: 1.w, color: Colors.grey),
                              top: BorderSide(width: 1.w, color: Colors.grey),
                              bottom:
                                  BorderSide(width: 1.w, color: Colors.grey)),
                          borderRadius: BorderRadius.circular(15.sp),
                        ),*/
                            child: Image.asset(
                              ImageAsset.google1,
                              width: MediaQuery.of(context).size.width * 0.14,
                            )
                            //),
                            ),
                      ],
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Strings.dontHaveAnAccount,
                          style: GoogleFonts.robotoSlab(
                              color: Colors.black, fontSize: 18.sp),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamedAndRemoveUntil(
                                context,
                                RouteConstants.signUpScreen,
                                (Route<dynamic> route) => false);
                          },
                          child: Text(
                            Strings.signUp,
                            style: GoogleFonts.robotoSlab(
                                color: AppColor.appThemeDark, fontSize: 18.sp),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
    );
  }
}
