import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_and_type/main.dart';

import '../Utils/constants/lottie.dart';

void hideKeyBoard() {
  //Utils.logD("Hide keyboard", "hideed");
  WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
}

/*void showLoaderDialog() {
  showGeneralDialog(
      context: navigatorKey.currentContext!,
      pageBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return Center(
          child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
        );
      });
}*/
