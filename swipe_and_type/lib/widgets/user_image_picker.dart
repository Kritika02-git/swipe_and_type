import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/constants/strings.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';

import '../Utils/constants/colors.dart';
import '../Utils/constants/images.dart';

class UserImagePicker extends StatefulWidget {
   UserImagePicker({super.key, required this.onPickImage, this.fromProfileViewer = false});

  final void Function(File pickedImage) onPickImage;
  bool fromProfileViewer;
  @override
  State<UserImagePicker> createState() => _UserImagePickerState();
}

class _UserImagePickerState extends State<UserImagePicker> {
  File? _pickedImageFile;
  Image img = Image.asset(ImageAsset.defaultImage);
  Image pencil = Image.asset(ImageAsset.pencil);
  void _pickedImage() async {
    Navigator.of(context).pop();
    final pickedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _pickedImageFile = File(pickedImage.path);
    });

    widget.onPickImage(_pickedImageFile!);
  }

  void _pickedImageCamara() async {
    Navigator.of(context).pop();
    final pickedImage =
        await ImagePicker().pickImage(source: ImageSource.camera);

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _pickedImageFile = File(pickedImage.path);
    });

    widget.onPickImage(_pickedImageFile!);
  }

  showBottomSheet() {
    return showModalBottomSheet(
      enableDrag: true,
        context: context,
        backgroundColor: Colors.white,
        builder: (context) {
          return Wrap(
            children: [
              ListTile(
                leading: Icon(
                  Icons.photo_library,
                  color: Colors.black,
                ),
                title: Text(
                  Strings.chooseFromGallery,
                  style: GoogleFonts.lato(fontSize: 20.sp, color: Colors.black, fontWeight: FontWeight.bold),
                ),
                onTap: _pickedImage,
              ),
              ListTile(
                  leading: Icon(Icons.camera_alt, color:Colors.black),
                  title: Text(Strings.takeAPicture,
                      style: GoogleFonts.lato(fontSize: 20.sp, color: Colors.black, fontWeight: FontWeight.bold)),
                  onTap: _pickedImageCamara)
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<userProfileProvider>(
  builder: (context, provider, child) {
    Image profileViewer = Image.network(provider.image);
  return Stack(
      children: [
        GestureDetector(
          onTap: showBottomSheet,
          child: CircleAvatar(
            //backgroundImage:widget.fromProfileViewer ? profileViewer.image : img.image ,
            radius: 90,
            //backgroundColor: Colors.grey,
            foregroundImage:
                _pickedImageFile != null ? FileImage(_pickedImageFile!) : widget.fromProfileViewer ? profileViewer.image : img.image,
          ),
        ),
        Positioned(
          child: GestureDetector(
            onTap: showBottomSheet,
            child: CircleAvatar(
              radius: 25,
              backgroundImage: pencil.image,
            ),
          ),
          bottom: 0,
          right: 0,
        )
        /*TextButton.icon(
            onPressed: _pickedImage,
            icon: const Icon(Icons.image),
            label: Text(
              'Add Image',
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            )
        )*/
      ],
    );
  },
);
  }
}
