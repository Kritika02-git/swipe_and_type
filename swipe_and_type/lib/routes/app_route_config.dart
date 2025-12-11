import 'package:flutter/cupertino.dart';
import 'package:swipe_and_type/routes/app_route_constant.dart';
import 'package:swipe_and_type/ui/dashboard/chat_screen.dart';
import 'package:swipe_and_type/ui/dashboard/home_screen.dart';
import 'package:swipe_and_type/ui/dashboard/profile_viewer.dart';
import 'package:swipe_and_type/ui/inProgress/coming_soon.dart';
import 'package:swipe_and_type/ui/registrationSteps/location.dart';
import 'package:swipe_and_type/ui/registrationSteps/step10_education_or_profession.dart';
import 'package:swipe_and_type/ui/registrationSteps/step11_add_photos.dart';
import 'package:swipe_and_type/ui/registrationSteps/step1_name.dart';
import 'package:swipe_and_type/ui/registrationSteps/step2_gender.dart';
import 'package:swipe_and_type/ui/registrationSteps/step6_interests.dart';
import 'package:swipe_and_type/ui/registrationSteps/step7_preferred_gender.dart';
import 'package:swipe_and_type/ui/registrationSteps/step9_dealbreakers.dart';
import 'package:swipe_and_type/ui/screens/splash_screen.dart';
import 'package:swipe_and_type/ui/screens/start_sign_up_screen.dart';
import 'package:swipe_and_type/widgets/drawer_widgets.dart';

import '../ui/AuthScreens/sign_in_screen.dart';
import '../ui/AuthScreens/sign_up_screen.dart';
import '../ui/dashboard/card_screen.dart';
import '../ui/dashboard/settings.dart';
import '../ui/registrationSteps/step3_birthday.dart';
import '../ui/registrationSteps/step4_height.dart';
import '../ui/registrationSteps/step5_bio.dart';
import '../ui/registrationSteps/step8_goal.dart';
import '../ui/screens/start_screen.dart';
import '../ui/screens/welcome_screen.dart';
import '../widgets/loader.dart';
import '../widgets/zoom_drawer.dart';

class AppRouteConfig {
  static Map<String, Widget Function(BuildContext)> appRouter = {
    RouteConstants.splashScreen:(context) => SplashScreen(),
    RouteConstants.welcomeScreen:(context) => WelcomeScreen(),
    RouteConstants.signUpScreen:(context) => SignUpScreen(),
    RouteConstants.signInScreen:(context) => SignInScreen(),
    RouteConstants.startScreen:(context) => StartScreen(),
    RouteConstants.step1Name:(context) => Step1Name(),
    RouteConstants.step2Gender:(context) => Step2Gender(),
    RouteConstants.step3Birthday:(context) => Step3Birthday(),
    RouteConstants.step4Height:(context) => Step4Height(),
    RouteConstants.step5Bio:(context) => Step5Bio(),
    RouteConstants.step6Interests:(context) => Step6Interests(),
    RouteConstants.step7PreferredGender:(context) => Step7PreferredGender(),
    RouteConstants.step8Goal:(context) => Step8Goal(),
    RouteConstants.step9Dealbreakers:(context) => Step9Dealbreakers(),
    RouteConstants.step10EducationOrProfession:(context) => Step10EducationOrProfession(),
    RouteConstants.step11AddPhotos:(context) => Step11AddPhotos(),
    RouteConstants.cardScreen:(context) => CardScreen(),
    RouteConstants.startSignUpScreen:(context) => StartSignUpScreen(),
    RouteConstants.comingSoon:(context) => ComingSoon(),
    RouteConstants.homeScreen:(context) => HomeScreen(),
    RouteConstants.homeScreenFromDrawer:(context) => Zoom(),
    RouteConstants.settings:(context) => Settings(),
    RouteConstants.profileViewer:(context) => ProfileViewer(),
    RouteConstants.loader:(context) => Loader(),
    RouteConstants.chatScreen:(context) => ChatScreen(),
  };
}