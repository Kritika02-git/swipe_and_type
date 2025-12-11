import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:swipe_and_type/main.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';
import '../Utils/Resources/resource.dart';
import '../Utils/constants/strings.dart';
import '../routes/app_route_constant.dart';

class authProviders {
  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      Navigator.of(context).pushNamed(RouteConstants.loader);
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      debugPrint("Working $googleUser");
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;
      FirebaseAuth auth = FirebaseAuth.instance;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      //await user!.updateProfile(displayName: name);
      //await user.reload();
      final UserCredential authResult =
          await FirebaseAuth.instance.signInWithCredential(credential);
      User? user = authResult.user;
      if (authResult.additionalUserInfo!.isNewUser) {
        Navigator.of(context).pushNamedAndRemoveUntil(
            RouteConstants.step1Name, (Route<dynamic> route) => false);
        user = auth.currentUser;
        List<bool> onboarding = [
          false,
          false,
          false,
          false,
          false,
          false,
          false
        ];
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .set({
          'userId': user?.uid,
          'email': user?.email ?? " ",
          'image_url': user?.photoURL ?? "",
          'onboarding': onboarding,
          'height': 0,
          'Bio': "",
          'superLike':[],
          'like':[],
          'latitude': 0.0,
          'longitude': 0.0,
          'username': '',
          'gender': "",
          'Date of Birth': "",
          'age': 0,
          'Passion': [],
          'preferredGender': [],
          'deviceToken': fcmToken,
          'matched':[]
        });
      } else {
        var myData = await userProfileProvider().getUserData(user);
        debugPrint(myData.data().toString());
        //List<dynamic> onboarding = [false, false, false, false, false, false, false];
        List<dynamic> onboardingBackend = myData['onboarding'];
        debugPrint('onboarding ${myData['onboarding']}');
        if (onboardingBackend[0] == false) {
          Navigator.pushNamedAndRemoveUntil(context, RouteConstants.step1Name,
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[1] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step2Gender,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[2] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step3Birthday,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[3] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step4Height,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[4] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step5Bio,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[5] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step6Interests,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[6] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step7PreferredGender,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else if (onboardingBackend[7] == false) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.step7PreferredGender,
              arguments: {'isFromSplash': true},
              (Route<dynamic> route) => false);
        } else {
          //debugPrint("Check $uid");
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouteConstants.homeScreenFromDrawer,
              (Route<dynamic> route) => false);
        }
      }
    } on Exception catch (e) {
      Navigator.of(context).pop();
      Fluttertoast.showToast(msg: Strings.somethingWrongHappened);
      print('exception->$e');
    }
  }

  Future<Object?> signInWithFacebook(BuildContext context) async {
    try {
      Navigator.of(context).pushNamed(RouteConstants.loader);
      final LoginResult result = await FacebookAuth.instance.login();
      switch (result.status) {
        case LoginStatus.success:
          Navigator.of(context).pop();
          final AccessToken accessToken = result.accessToken!;
          final OAuthCredential credential =
              FacebookAuthProvider.credential(accessToken.tokenString);
          FirebaseAuth auth = FirebaseAuth.instance;
          final UserCredential authResult =
              await FirebaseAuth.instance.signInWithCredential(credential);
          User? user = authResult.user;
          if (authResult.additionalUserInfo!.isNewUser) {
            Navigator.of(context).pushNamedAndRemoveUntil(
                RouteConstants.step1Name, (Route<dynamic> route) => false);
            user = auth.currentUser;
            List<bool> onboarding = [
              false,
              false,
              false,
              false,
              false,
              false,
              false
            ];
            await FirebaseFirestore.instance
                .collection('users')
                .doc(user?.uid)
                .set({
              'userId': user?.uid,
              'email': user?.email ?? " ",
              'image_url': user?.photoURL ?? "",
              'onboarding': onboarding,
              'height': 0,
              'Bio': "",
              'superLike':[],
              'like':[],
              'latitude': 0.0,
              'longitude': 0.0,
              'username': '',
              'gender': "",
              'Date of Birth': "",
              'age': 0,
              'Passion': [],
              'preferredGender': [],
              'deviceToken': fcmToken,
              'matched':[]
            });
          } else {
            var myData = await userProfileProvider().getUserData(user);
            debugPrint(myData.data().toString());
            //List<dynamic> onboarding = [false, false, false, false, false, false, false];
            List<dynamic> onboardingBackend = myData['onboarding'];
            debugPrint('onboarding ${myData['onboarding']}');
            if (onboardingBackend[0] == false) {
              Navigator.pushNamedAndRemoveUntil(context,
                  RouteConstants.step1Name, (Route<dynamic> route) => false);
            } else if (onboardingBackend[1] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step2Gender,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[2] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step3Birthday,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[3] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step4Height,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[4] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step5Bio,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[5] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step6Interests,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[6] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step7PreferredGender,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else if (onboardingBackend[7] == false) {
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.step7PreferredGender,
                  arguments: {'isFromSplash': true},
                  (Route<dynamic> route) => false);
            } else {
              //debugPrint("Check $uid");
              Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteConstants.homeScreenFromDrawer,
                  (Route<dynamic> route) => false);
            }
          }
          return Resource(status: Status.Success);
        case LoginStatus.cancelled:
          Navigator.of(context).pop();
          return Resource(status: Status.Cancelled);
        case LoginStatus.failed:
          Navigator.of(context).pop();
          return Resource(status: Status.Error);
        default:
          return null;
      }
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop();
      Fluttertoast.showToast(msg: Strings.somethingWrongHappened);
      throw e;
    }
  }

  Future<void> signOut() async {
    dynamic abc = FirebaseAuth.instance.hashCode.toString();
    dynamic sbc = FirebaseAuth.instance.hashCode.toString();
    debugPrint("FIREBASE AUTH INSTANCEs");
    debugPrint(abc);
    debugPrint(sbc);
    final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
    return _firebaseAuth.signOut();
  }
}
