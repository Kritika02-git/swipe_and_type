import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';

import '../../Utils/constants/colors.dart';
import '../../Utils/constants/strings.dart';
import '../../Utils/validator/text_field_validation.dart';
import '../../routes/app_route_constant.dart';
import '../../widgets/app_bar.dart';

class Step10EducationOrProfession extends StatelessWidget {
  const Step10EducationOrProfession({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    AutovalidateMode? autovalidateMode;
    TextEditingController eduController = TextEditingController();
    
    return Scaffold(
      appBar: AppBarNew(),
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
                  totalSteps: 11,
                  currentStep: 10,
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
                  Strings.tellUsAboutYourEducationAndCareer,
                  style: GoogleFonts.robotoSlab(fontSize: 35.sp,color: Colors.black),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 25.h,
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
                          Strings.writeHere,
                          style: GoogleFonts.robotoSlab(color: Colors.black, fontSize: 20.sp),
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColor.signInButtonColor),
                            borderRadius: BorderRadius.circular(10.sp)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColor.signInButtonColor),
                            borderRadius: BorderRadius.circular(10.sp)),
                        /*contentPadding: EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 10.0),*/
                        helperText: " ",
                        isDense: true),
                    controller: eduController,
                    keyboardType: TextInputType.text,
                    autovalidateMode: autovalidateMode,
                    validator: (value) =>
                        validator(value ?? '', ValidationFor.password),
                    maxLines: 1,
                    inputFormatters: [
                      FilteringTextInputFormatter.singleLineFormatter
                    ],
                  ),
                ).applyPadding(top: 5.h),
                SizedBox(
                  height: 410.h,
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState != null &&
                        formKey.currentState!.validate()) {
                      var uid = FirebaseAuth.instance.currentUser!;
                      FirebaseFirestore.instance.collection('users').doc(
                          uid.uid).update({
                        'edu': eduController.text
                      });
                      Navigator.pushNamed(
                          context, RouteConstants.step11AddPhotos);
                    }
                    Navigator.of(context).pushNamed(RouteConstants.step11AddPhotos);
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
      ),
    );
  }
}
