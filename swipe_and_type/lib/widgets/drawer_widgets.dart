//Unused for now


import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/ui/dashboard/home_screen.dart';
import 'package:swipe_and_type/widgets/slider_view.dart';
import 'dart:math' as math;
import '../Utils/constants/colors.dart';
import '../Utils/constants/images.dart';
import '../Utils/constants/strings.dart';
import '../viewModel/userProfileProvider.dart';
bool isDrawerOpen1 = false;

class DrawerWidgets extends StatefulWidget {
  DrawerWidgets({Key? key}) : super(key: key);

  @override
  State<DrawerWidgets> createState() => _DrawerWidgetsState();
}

class _DrawerWidgetsState extends State<DrawerWidgets>
    with SingleTickerProviderStateMixin {

  final GlobalKey<SliderDrawerState> _sliderDrawerKey =
      GlobalKey<SliderDrawerState>();
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: Duration(seconds: 500));
  @override
  void initState() {
    super.initState();
  }

  void _toggleDrawer(userProfileProvider provider) {
    if (provider.isDrawerOpen1) {
      _sliderDrawerKey.currentState!.closeSlider();
      _controller.reverse();
    } else {
      _sliderDrawerKey.currentState!.openSlider();
      _controller.forward();
    }
      provider.isDrawerOpen1 = provider.isDrawerOpen1;
  }

  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser;
    if (uid != null) {
      fetchUser(uid, context);
    }
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: SliderDrawer(
            isDraggable: false,
            appBar: SliderAppBar(
                drawerIcon: GestureDetector(
                  onTap:()=> _toggleDrawer(provider),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 100),
                    child: provider.isDrawerOpen1
                        ? RotationTransition(
                      turns: Tween(begin: 0.0, end:0.25).animate(_controller),
                      child: Icon(Icons.close),
                        key: ValueKey('close'),
                    )
                        : RotationTransition(
                      turns: Tween(begin: 0.0, end: 0.25).animate(_controller),
                      child: CircleAvatar(
                        radius: 20,
                        key: ValueKey('avatar'),
                        backgroundImage: Image.network(provider.image).image,
                      ).applyPadding(left: 10.h),
                    ),
                  ),
                ),
                drawerIconColor: AppColor.signInButtonColor,
                trailing: IconButton(
                  icon: Image.asset(
                    ImageAsset.chat,
                    height: 30.h,
                  ),
                  onPressed: () {},
                ).applyPadding(right: 5.w),
                appBarPadding: EdgeInsets.only(top: 40.h),
                appBarHeight: 120.h,
                appBarColor: Colors.white,
                title: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaY: 5.0, sigmaX: 5.0),
                  enabled: provider.isDrawerOpen1,
                  child: Text(
                    Strings.swipeAndType,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.allura(
                        fontSize: 55.sp,
                        color: AppColor.signInButtonColor,
                        fontWeight: FontWeight.bold),
                  ).applyPadding(top: 10.h),
                )),
            key: _sliderDrawerKey,
            sliderOpenSize: 200.w,
            slider: SliderView(
              //viewModel: provider,
              onItemClick: (title) {
                _sliderDrawerKey.currentState!.closeSlider();
              },
            ),
            child: HomeScreen(),
          ),
        );
      },
    );
  }

  Future<void> fetchUser(uid, BuildContext context) async {
    await context.read<userProfileProvider>().getUserData(uid);
  }
}
