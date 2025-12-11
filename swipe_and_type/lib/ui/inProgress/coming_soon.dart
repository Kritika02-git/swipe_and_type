import 'package:flutter/material.dart';

import '../../Utils/constants/images.dart';

class ComingSoon extends StatelessWidget {
  const ComingSoon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Image.asset(ImageAsset.comingSoon)],
      ),
    );
  }
}
