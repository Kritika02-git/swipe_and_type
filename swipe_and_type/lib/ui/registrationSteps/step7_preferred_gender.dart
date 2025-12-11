import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/ui/registrationSteps/location.dart';

import '../../Utils/Resources/resource.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../routes/app_route_constant.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';
import '../dashboard/home_screen.dart';

class Step7PreferredGender extends StatefulWidget {
  const Step7PreferredGender({Key? key}) : super(key: key);

  @override
  State<Step7PreferredGender> createState() => _Step7PreferredGenderState();
}

class _Step7PreferredGenderState extends State<Step7PreferredGender> {
  //userProfileProvider dataClass = userProfileProvider();
  String _selectedGender = '';

  List<Map> genderOptions = [
    {"name": "Male", "isChecked": false},
    {"name": "Female", "isChecked": false},
    {
      "name": "Non-Binary",
      "isChecked": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    var uid = FirebaseAuth.instance.currentUser;
    fetchUser(uid);
  }

  List<String> selectedGender = [];

  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser;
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
                child: Column(
                  children: [
                    StepProgressIndicator(
                      totalSteps: 7,
                      currentStep: 7,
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
                        colors: [Colors.grey, Colors.white70],
                      ),
                    ).applyPadding(left: 15.w, right: 15.w, top: 25.h),
                    SizedBox(
                      height: 30.h,
                    ),
                    //SizedBox(height: 5.h,),
                    Text(
                      Strings.selectTheGendersYoudLikeToMatchWith,
                      style: GoogleFonts.robotoSlab(fontSize: 35.sp),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 45.h,
                    ),
                    Column(
                        children: genderOptions.map((hobby) {
                      return CheckboxListTile(
                          selected: hobby["isChecked"],
                          value: hobby["isChecked"],
                          title: Text(
                            hobby["name"],
                            style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                          ),
                          onChanged: (newValue) {
                            setState(() {
                              hobby["isChecked"] = newValue;
                              if (hobby["isChecked"] == true) {
                                if (provider.selectedGender.contains(
                                    hobby["name"].toString().toLowerCase())) {
                                } else {
                                  provider.selectedGender.add(
                                      hobby["name"].toString().toLowerCase());
                                }
                              } else if (hobby["isChecked"] == false) {
                                if (provider.selectedGender
                                    .contains(hobby["name"].toLowerCase())) {
                                  provider.selectedGender.remove(
                                      hobby["name"].toString().toLowerCase());
                                }
                              }
                              debugPrint("Qwer $provider.selectedGender");
                            });
                          });
                    }).toList()),
                    /*ListTile(
                  leading: Radio<String>(
                    value: 'male',
                    groupValue: _selectedGender,
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value!;
                      });
                    },
                  ),
                  title: Text(
                    Strings.male,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                ),
                ListTile(
                  leading: Radio<String>(
                    value: 'female',
                    groupValue: _selectedGender,
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value!;
                      });
                    },
                  ),
                  title: Text(
                    Strings.female,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                ),
                ListTile(
                  leading: Radio<String>(
                    value: 'nonbinary',
                    groupValue: _selectedGender,
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value!;
                      });
                    },
                  ),
                  title: Text(
                    Strings.nonBinary,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                ),
                ListTile(
                  leading: Radio<String>(
                    value: 'rathernotsay',
                    groupValue: _selectedGender,
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value!;
                      });
                    },
                  ),
                  title: Text(
                    Strings.ratherNotSay,
                    style: GoogleFonts.robotoSlab(fontSize: 20.sp),
                  ),
                ),*/
                    SizedBox(
                      height: 290.h,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        debugPrint('Hello $provider.selectedGender');
                        if (provider.selectedGender.isNotEmpty) {
                          List<bool> onboarding = [
                            true,
                            true,
                            true,
                            true,
                            true,
                            true,
                            true,
                            false
                          ];
                          var uid = FirebaseAuth.instance.currentUser!;
                          FirebaseFirestore.instance
                              .collection('users')
                              .doc(uid.uid)
                              .update({
                            'preferredGender': provider.selectedGender,
                            'onboarding': onboarding
                          });
                          getCurrentLocation();
                        } else {
                          Fluttertoast.showToast(
                              msg: Strings
                                  .pleaseSelectTheGenderYoudLikeToMatchWith);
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
          );
        }
      },
    );
  }

  String _locationMessage = "";

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _locationMessage = 'Location services are disabled.';
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _locationMessage = 'Location permissions are denied.';
          Fluttertoast.showToast(msg: Strings.sorryYouCannotProceedWithoutThis);
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _locationMessage =
            'Location permissions are permanently denied, we cannot request permissions.';
        Fluttertoast.showToast(msg: Strings.sorryYouCannotProceedWithoutThis);
      });
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    _storeUserLocation(position);
    Navigator.pushNamedAndRemoveUntil(
        context, RouteConstants.homeScreenFromDrawer, (Route<dynamic> route) => false,
        arguments: {'isFromSplash': false});
  }

  Future<void> _storeUserLocation(Position position) async {
    var uid = FirebaseAuth.instance.currentUser!;
    List<bool> onboardingLocation = [
      true,
      true,
      true,
      true,
      true,
      true,
      true,
      true
    ];
    FirebaseFirestore.instance.collection('users').doc(uid.uid).update({
      'latitude': position.latitude,
      'longitude': position.longitude,
      'onboarding': onboardingLocation
    });
  }

  Future<void> fetchUser(uid) async {
    final provider = context.read<userProfileProvider>();
    await provider.getUserData(uid);
    if (provider.selectedGender != []) {
      var i;
      for (var value in genderOptions) {
        if (provider.selectedGender.contains(value['name'].toLowerCase())) {
          value['isChecked'] = true;
        }
      }
      debugPrint("WEr ${genderOptions}");
    }
  }
}
