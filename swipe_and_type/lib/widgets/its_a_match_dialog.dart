import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../Utils/constants/colors.dart';
import '../Utils/constants/strings.dart';

class ItsAMatchDialog extends StatelessWidget {
  String imageUrl = '';
  String userImageUrl = '';
  String name ='';
  ItsAMatchDialog(
      {Key? key, required this.imageUrl, required this.userImageUrl, required this.name})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        return AlertDialog(
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(Strings.itsAMatch,
                  style: GoogleFonts.allura(
                      fontSize: 40.sp,
                      color: AppColor.colorPalatteGenerated,
                      fontWeight: FontWeight.bold)),
              Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 55.sp,
                        backgroundImage: NetworkImage(userImageUrl),
                      ),
                      CircleAvatar(
                        radius: 55.sp,
                        backgroundImage: NetworkImage(imageUrl),
                      ),
                    ],
                  ),
                  Positioned(
                    left: 30.w,
                    right: 30.w,
                    child: Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 60.sp,
                    )
                  ),
                ],
              ),
              SizedBox(height: 20.h,),
              SizedBox(
                width: 250.w,
                child: Text("You and ${name} have liked each other", style: GoogleFonts.robotoSlab(
                    fontSize: 18.sp,
                    //color: AppColor.colorPalatteGenerated,
                    ), textAlign: TextAlign.center,),
              ),
              SizedBox(height: 20.h,),
              ElevatedButton(
                onPressed: (){},
                child: Text(
                  Strings.sendAMessage,
                  style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 25.sp, fontWeight: FontWeight.bold),
                ).applyPadding(
                    top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.sp)),
                  backgroundColor: AppColor.signUpButtonColor.withOpacity(0.2),
                  elevation: 4,
                  alignment: Alignment.center,
                ),
              ),
              SizedBox(height: 20.h,),
              ElevatedButton(
                onPressed: (){Navigator.of(context).pop();},
                child: Text(
                  Strings.keepSwiping,
                  style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 25.sp, fontWeight: FontWeight.bold),
                ).applyPadding(
                    top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.sp)),
                  backgroundColor: AppColor.colorPalatteGenerated.withOpacity(0.5),
                  elevation: 4,
                  alignment: Alignment.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
