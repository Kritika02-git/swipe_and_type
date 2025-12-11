import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swipe_and_type/Utils/constants/images.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/routes/app_route_constant.dart';

import '../Utils/constants/colors.dart';
import '../Utils/constants/strings.dart';

class AppBarNew extends StatefulWidget implements PreferredSizeWidget {
  bool showBackButton;

  var systemOverlayStyle;
  double? leftPadding;
  Builder? leading;
  double? fontSize;
  bool isStep1 = false;
  bool isTrailingVisible;
  AppBarNew(
      {Key? key,
      this.preferredSize = const Size.fromHeight(kToolbarHeight),
      this.showBackButton = true,
      this.systemOverlayStyle,
      this.leading,
      this.isStep1 = false,
      this.fontSize,
      this.leftPadding,
      this.isTrailingVisible = false})
      : super(key: key);

  @override
  State<AppBarNew> createState() => _AppBarNewState();

  @override
  final Size preferredSize;
}

class _AppBarNewState extends State<AppBarNew> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
        actions: [
          widget.isTrailingVisible? IconButton(
            icon: Image.asset(
              ImageAsset.chat,
              height: 30.h,
            ),
            onPressed: () {
              Navigator.of(context).pushNamed(RouteConstants.chatScreen);
            },
          ).applyPadding(right: 5.w) : SizedBox()
        ],
        toolbarHeight: 90.h,
        systemOverlayStyle:
            SystemUiOverlayStyle(statusBarColor: AppColor.appThemeLight),
        automaticallyImplyLeading: true,
        leading: widget.leading != null
            ? widget.leading
            : widget.showBackButton
                ? IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: AppColor.signInButtonColor,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  )
                : SizedBox(
                    width: 1.w,
                  ),
        title: Text(
          Strings.swipeAndType,
          textAlign: TextAlign.center,
          style: GoogleFonts.allura(
              fontSize: (widget.showBackButton || widget.isStep1)
                  ? 47.sp
                  : widget.fontSize ?? 55.sp,
              color: AppColor.signInButtonColor,
              fontWeight: FontWeight.bold),
        ).applyPadding(
            left: (widget.showBackButton || widget.isStep1)
                ? 47.w
                : widget.leftPadding ?? 30.w,
            top: 10.h));
  }
}
