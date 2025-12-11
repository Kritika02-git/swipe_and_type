import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/functions/custom_functions.dart';
import 'package:swipe_and_type/main.dart';
import 'package:swipe_and_type/viewModel/authProviders.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/images.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../Utils/validator/text_field_validation.dart';
import '../../routes/app_route_constant.dart';
import '../../widgets/user_image_picker.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController mobileNumberController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  AutovalidateMode? autoValidateMode;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  File? _selectedImage;
  bool passwordVisibility = true;
  bool isLoading = false;
  FocusNode focusNode = FocusNode();

/*  @override
  void initState(){
    super.initState();
    FocusScope.of(context).requestFocus(null);
  }*/
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body:isLoading
          ? Center(
        child:
        Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
      )
          :  SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  Strings.signUp,
                  style: GoogleFonts.lato(
                      fontSize: 40.sp, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.left,
                ).applyPadding( top: 30.h),
              ),
              /*SizedBox(
                height: 10.h,
              ),*/
              Center(
                child: UserImagePicker(onPickImage: (pickedImage){
                  _selectedImage = pickedImage;
                }).applyPadding(top: 30.h),
              ),
              /*Lottie.asset(LottieFile.signUpScreen,
                  height: 280.h, width: 430.w),*/
              SizedBox(
                height: 50.h,
              ),
              /*Text(
                Strings.enterYourEmail,
                style: GoogleFonts.lato(fontSize: 20.sp),
              ).applyPadding(left: 30.w),*/
              SizedBox(
                width: 370.w,
                height: 70.h,
                child: TextFormField(
                  focusNode: focusNode,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.circular(10.sp)),
                      label: Text(
                        Strings.email,
                        style: GoogleFonts.robotoSlab(color: Colors.black),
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
              SizedBox(height:15.h),
              SizedBox(
                width: 370.w,
                height: 70.h,
                child: TextFormField(
                  obscureText:passwordVisibility ? true : false,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.circular(10.sp)),
                      label: Text(
                        Strings.password,
                        style: GoogleFonts.robotoSlab(color: Colors.black),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10.sp)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10.sp)),
                      helperText: " ",
                      suffixIcon: IconButton(
                        icon: Icon(passwordVisibility
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          passwordVisibility = !passwordVisibility;
                          setState(() {

                          });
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
              Row(
                children: [
                  Flexible(
                    fit: FlexFit.tight,
                    flex: 1,
                    child: Divider(
                      color: Colors.grey,
                      thickness: 1.h,
                      indent: 30,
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
                    flex: 1,
                    fit: FlexFit.tight,
                    child: Divider(
                      color: Colors.grey,
                      endIndent: 30,
                      thickness: 1.h,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () async {
                      await authProviders().signInWithFacebook(context);
                    },
                    /*child: Container(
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
                   // ),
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
              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    autoValidateMode = AutovalidateMode.onUserInteraction;
                  });
                  if (formKey.currentState != null &&
                      formKey.currentState!.validate()) {
                    if(_selectedImage == null){
                      Fluttertoast.showToast(
                          msg: Strings.pleaseSelectADisplayImage);
                    }
                    else{
                      FirebaseAuth auth = FirebaseAuth.instance;
                      User? user;
                      try {
                        setState(() {
                          isLoading = true;
                        });
                        UserCredential userCredential =
                        await auth.createUserWithEmailAndPassword(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                        Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step1Name,(Route<dynamic> route) => false);
                        final storageRef = FirebaseStorage.instance.ref().child('user_images').child(
                            '${userCredential.user!.uid}.jpg');

                        await storageRef.putFile(_selectedImage!);
                        final imageUrl = await storageRef.getDownloadURL();
                        user = userCredential.user;
                        //await user!.updateProfile(displayName: name);
                        //await user.reload();
                        user = auth.currentUser;
                        List<bool> onboarding = [false, false, false, false, false, false, false];
                        await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
                          'userId': userCredential.user!.uid,
                          'email': emailController.text,
                          'image_url': imageUrl,
                          'onboarding': onboarding,
                          'height':0,
                          'Bio':"",
                          'latitude': 0.0,
                          'longitude':0.0,
                          'username': '',
                          'gender' :"",
                          'superLike':[],
                          'like':[],
                          'Date of Birth' : "",
                          'age':0,
                          'Passion':[],
                          'preferredGender' :[],
                          'deviceToken': fcmToken,
                          'matched':[]
                        });
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          Fluttertoast.showToast(
                              msg: Strings.thePasswordProvidedIsTooWeak);
                          print(Strings.thePasswordProvidedIsTooWeak);
                        } else if (e.code == 'email-already-in-use') {
                          Fluttertoast.showToast(
                              msg: Strings.theAccountAlreadyExistsForThatEmail);
                          print(Strings.theAccountAlreadyExistsForThatEmail);
                        }
                        setState(() {
                          isLoading = false;
                        });
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                        });
                        print(e);
                      }
                    }
                  } else {
                    Fluttertoast.showToast(
                        msg: Strings.pleaseFillAllFieldsCorrectly);
                    return;
                  }
                  //setState(() {});
                  //return user;
                },
                child: Text(
                  Strings.signUpButton,
                  style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 25.sp),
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
              SizedBox(
                height: 50.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Strings.alreadyHaveAnAccount,
                    style: GoogleFonts.robotoSlab(color: Colors.black, fontSize: 18.sp),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(context, RouteConstants.signInScreen,(Route<dynamic> route) => false);
                    },
                    child: Text(
                      Strings.signIn,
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
    ));
  }
}
