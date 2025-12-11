import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/widgets/slider_view.dart';
import 'package:swipe_and_type/widgets/test_page.dart';

import '../viewModel/userProfileProvider.dart';
import 'drawer_body.dart';

final ZoomDrawerController z = ZoomDrawerController();

class Zoom extends StatefulWidget {
  const Zoom({Key? key}) : super(key: key);

  @override
  _ZoomState createState() => _ZoomState();
}

class _ZoomState extends State<Zoom> {
  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser;
    if (uid != null) {
      fetchUser(uid, context);
    }
    return Consumer<userProfileProvider>(
      builder: (context, provider, child) {
        return ZoomDrawer(
          controller: z,
          clipMainScreen: true,
          //mainScreenAbsorbPointer: false,
          borderRadius: 50,
          showShadow: true,
          openCurve: Curves.easeInOut,
          slideWidth: MediaQuery.of(context).size.width * 0.75,
          duration: const Duration(milliseconds: 500),
          menuScreenTapClose: true,
          angle: 0.0,
          mainScreenTapClose: true,
          menuBackgroundColor: Colors.white,
          mainScreen: const Body(),
          moveMenuScreen: false,
          menuScreen: Scaffold(
              backgroundColor: Colors.white,
              body:
                  SliderView() /*Center(
          child: InkWell(
            onTap: () {
              final navigator = Navigator.of(
                context,
              );
              z.close?.call()?.then(
                    (value) => navigator.push(
                  MaterialPageRoute(
                    builder: (_) => TestPage(),
                  ),
                ),
              );
            },
            child: Text(
              "Push Page",
              style: TextStyle(fontSize: 24.0, color: Colors.black),
            ),
          ),
        ),*/
              ),
        );
      },
    );
    return ZoomDrawer(
      controller: z,
      borderRadius: 24,
      // showShadow: true,
      openCurve: Curves.fastOutSlowIn,
      slideWidth: MediaQuery.of(context).size.width * 0.65,
      duration: const Duration(milliseconds: 500),
      // angle: 0.0,
      menuBackgroundColor: Colors.blue,
      mainScreen: const Body(),
      moveMenuScreen: false,
      menuScreen: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: InkWell(
            onTap: () {
              final navigator = Navigator.of(
                context,
              );
              z.close?.call()?.then(
                    (value) => navigator.push(
                      MaterialPageRoute(
                        builder: (_) => TestPage(),
                      ),
                    ),
                  );
            },
            child: Text(
              "Push Page",
              style: TextStyle(fontSize: 24.0, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> fetchUser(uid, BuildContext context) async {
    await context.read<userProfileProvider>().getUserData(uid);
  }
}
