import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:intl/intl.dart';
import '../../Utils/Resources/resource.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';

class Step3Birthday extends StatefulWidget {
  Step3Birthday({Key? key}) : super(key: key);

  @override
  State<Step3Birthday> createState() => _Step3BirthdayState();
}

class _Step3BirthdayState extends State<Step3Birthday> {
  TextEditingController selectedDate = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  int? age;
  DateTime? ageCalculator;

  var uid = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    if (uid != null) {
      fetchUser(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      StepProgressIndicator(
                        totalSteps: 7,
                        currentStep: 3,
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
                        Strings.whenIsYourBirthday,
                        style: GoogleFonts.robotoSlab(fontSize: 35.sp),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 45.h,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () async {
                          final pickedDate = await showDatePicker(
                              context: context,
                              firstDate: DateTime(DateTime.now().year - 48),
                              initialDatePickerMode: DatePickerMode.year,
                              lastDate: DateTime(DateTime.now().year - 18));
                          if (pickedDate != null &&
                              pickedDate != provider.selectedDate.text) {
                            //DateFormat format = Dateormat("dd.MM.yyyy");
                            //print(format.parse(pickedDate.toString()));
                            String dateTime = pickedDate.toString();
                            provider.selectedDate.text =
                                dateTime.substring(0, 10);
                            ageCalculator = pickedDate;
                            //setState(() {});
                          }
                        },
                        child: AbsorbPointer(
                          child: SizedBox(
                            width: 370.w,
                            height: 70.h,
                            child: TextFormField(
                              readOnly: true,
                              style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                              textAlign: TextAlign.left,
                              decoration: InputDecoration(
                                  suffixIcon: Icon(Icons.calendar_today),
                                  /*onPressed: () async {
                                final pickedDate = await showDatePicker(
                                    context: context,
                                    firstDate: DateTime(DateTime.now().year - 48),
                                    initialDatePickerMode: DatePickerMode.year,
                                    lastDate: DateTime(DateTime.now().year - 18));
                                if (pickedDate != null &&
                                    pickedDate != selectedDate.text) {
                                  //DateFormat format = DateFormat("dd.MM.yyyy");
                                  //print(format.parse(pickedDate.toString()));
                                  String dateTime = pickedDate.toString();
                                  selectedDate.text = dateTime.substring(0, 10);
                                  ageCalculator = pickedDate;
                                  setState(() {});
                                }
                              },*/
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(width: 2),
                                      borderRadius:
                                          BorderRadius.circular(10.sp)),
                                  label: Text(
                                    Strings.dateFormat,
                                    style: GoogleFonts.robotoSlab(
                                        color: Colors.black, fontSize: 20.sp),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: AppColor.signInButtonColor),
                                      borderRadius:
                                          BorderRadius.circular(10.sp)),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: AppColor.signInButtonColor),
                                      borderRadius:
                                          BorderRadius.circular(10.sp)),
                                  /*contentPadding: EdgeInsets.symmetric(
                                              vertical: 10.0, horizontal: 10.0),*/
                                  helperText: " ",
                                  isDense: true),
                              //controller: passwordController,
                              keyboardType: TextInputType.text,
                              controller: provider.selectedDate,
                              //autovalidateMode: autoValidateMode,
                              /*validator: (value) =>
                            validator(value ?? '', ValidationFor.password),*/
                              maxLines: 1,
                              inputFormatters: [
                                FilteringTextInputFormatter.singleLineFormatter
                              ],
                            ),
                          ).applyPadding(top: 5.h),
                        ),
                      ),
                      SizedBox(
                        height: 466.h,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState != null &&
                              formKey.currentState!.validate()) {
                            if (ageCalculator == null) {
                              debugPrint(
                                  "${provider.selectedDate.text} Lets see");
                              ageCalculator = provider.selectedDate.text != ""
                                  ? DateTime.parse(provider.selectedDate.text)
                                  : null;
                            }
                            if (ageCalculator == null){
                              Fluttertoast.showToast(
                                  msg: Strings.noBirthdaySelected);
                              return;
                            }
                            if (DateTime.now().month - ageCalculator!.month >
                                0) {
                              age = (DateTime.now().year - ageCalculator!.year);
                            } else if (DateTime.now().month -
                                    ageCalculator!.month ==
                                0) {
                              if (DateTime.now().day - ageCalculator!.day >=
                                  0) {
                                age =
                                    (DateTime.now().year - ageCalculator!.year);
                              } else {
                                age = (DateTime.now().year -
                                        ageCalculator!.year) -
                                    1;
                              }
                            } else {
                              age =
                                  (DateTime.now().year - ageCalculator!.year) -
                                      1;
                            }
                            List<bool> onboarding = [
                              true,
                              true,
                              true,
                              false,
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
                              'Date of Birth': provider.selectedDate.text,
                              'age': age,
                              'onboarding': onboarding
                            });
                            Navigator.pushNamed(
                                context, RouteConstants.step4Height,
                                arguments: {'isFromSplash': false});
                          } else {
                            Fluttertoast.showToast(
                                msg: Strings.noBirthdaySelected);
                            return;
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
            ),
          );
        }
      },
    );
  }

  Future<void> fetchUser(uid) async {
    await context.read<userProfileProvider>().getUserData(uid);
  }
}
