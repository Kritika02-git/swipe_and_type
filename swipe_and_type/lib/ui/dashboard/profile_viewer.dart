import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../../widgets/app_bar.dart';
import '../../widgets/user_image_picker.dart';

class ProfileViewer extends StatefulWidget {
  const ProfileViewer({Key? key}) : super(key: key);

  @override
  _ProfileViewerState createState() => _ProfileViewerState();
}

class _ProfileViewerState extends State<ProfileViewer> {
  File? _selectedImage;

  @override
  Widget build(BuildContext context) {
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBarNew(
            showBackButton: true,
          ),
          body: Form(
              child: Column(
            children: [
              Center(
                child: UserImagePicker(onPickImage: (pickedImage) {
                  _selectedImage = pickedImage;
                }, fromProfileViewer: true,).applyPadding(top: 30.h),
              ),
            ],
          )),
        );
      },
    );
  }
}
