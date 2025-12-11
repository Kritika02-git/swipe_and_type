import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:swipe_and_type/Utils/constants/colors.dart';
import 'package:get/get.dart';
import 'package:swipe_and_type/routes/app_route_config.dart';
import 'package:swipe_and_type/ui/dashboard/home_screen.dart';
import 'package:swipe_and_type/ui/screens/splash_screen.dart';
import 'package:swipe_and_type/viewModel/cardSwipeProvider.dart';
import 'package:swipe_and_type/viewModel/chatScreenProvider.dart';
import 'package:swipe_and_type/viewModel/distanceCheckProvider.dart';
import 'package:swipe_and_type/viewModel/interestsProvider.dart';
import 'package:swipe_and_type/viewModel/splashScreenProvider.dart';
import 'package:swipe_and_type/viewModel/userProfileProvider.dart';
import 'firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void _configureFCMListeners() {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    // Handle incoming data message when the app is in the foreground
    print("Data message received: ${message.data}");
    // Extract data and perform custom actions
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    // Handle incoming data message when the app is in the background or terminated
    if (message.notification != null) {
      print('Message also contained a notification: ${message.notification}');
    }
    print("Data message opened: ${message.data}");
    // Extract data and perform custom actions
  });
}

BehaviorSubject<RemoteMessage> messageStreamControllerForeground =
BehaviorSubject<RemoteMessage>();
BehaviorSubject<Map> messageStreamControllerForegroundClick =
BehaviorSubject<Map<dynamic, dynamic>>();
BehaviorSubject<RemoteMessage> messageStreamControllerTerminated =
BehaviorSubject<RemoteMessage>();
BehaviorSubject<RemoteMessage> messageStreamControllerBackgroundClick =
BehaviorSubject<RemoteMessage>();

resetRxNotificationStream() {
  messageStreamControllerForeground = BehaviorSubject<RemoteMessage>();
  messageStreamControllerForegroundClick =
      BehaviorSubject<Map<dynamic, dynamic>>();
  messageStreamControllerTerminated = BehaviorSubject<RemoteMessage>();
  messageStreamControllerBackgroundClick = BehaviorSubject<RemoteMessage>();
}

Future setAndroidFireBase() async {
  await Firebase.initializeApp();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.max,
  );
// set local plugin
  await setLocalNotificationPlugin(channel);
}

Future setLocalNotificationPlugin(AndroidNotificationChannel channel) async {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  const AndroidInitializationSettings androidInitializationSetting =
  AndroidInitializationSettings('@mipmap/ic_launcher');
  const DarwinInitializationSettings iosInitializationSettings =  DarwinInitializationSettings();
  const InitializationSettings initializationSetting =  InitializationSettings(
      android: androidInitializationSetting, iOS: iosInitializationSettings);
  flutterLocalNotificationsPlugin.initialize(initializationSetting,
      onDidReceiveNotificationResponse: (notificationResponse) {
        if (notificationResponse.payload != null) {
          var payloadData = jsonDecode(notificationResponse.payload ?? "");
          messageStreamControllerForegroundClick.sink.add(payloadData);
        }
      });
  FirebaseMessaging.instance.getInitialMessage().then((message) {
    if (message != null) {
      messageStreamControllerTerminated.sink.add(message);
    }
  });
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    debugPrint("MessageReceived");
    debugPrint("MessageReceived Message => ${jsonEncode(message.toMap())}");
    debugPrint("MessageReceived Message => ${message.data}");
    //closeUnsubscribePop();
    if (notification != null && android != null) {
      flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(channel.id, channel.name,
                channelDescription: channel.description,
                priority: Priority.high,
                importance: Importance.high,
                ticker: 'ticker'
              // other properties...
            ),
          ),
          payload: jsonEncode(message.data));
    }
    messageStreamControllerForeground.sink.add(message);
  });
}

Future<void> _backgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
 /* final appDocumentDirectory = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDirectory.path);
  try {
    Hive.registerAdapter(NotificationModelAdapter());
  } catch (e) {
    log(e.toString());
  }
  final box = await Hive.openBox<NotificationModel>(hiveNotificationBox);
  box.add(NotificationModel(message.notification!.title ?? "placeHolder",
      message.notification!.body ?? "placeHolder"));*/
  //box.close();
  print("Handling a background message: ${message.messageId}");
  print("Handling background message: ${message.data}");
  // Process the incoming message and perform appropriate actions
}

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
var fcmToken;

void main() async {

  /*IO.Socket socket = IO.io('http://localhost:3000');
  socket.onConnect((_) {
    print('connect');
    socket.emit('msg', 'test');
  });
  socket.on('event', (data) => print(data));
  socket.onDisconnect((_) => print('disconnect'));
  socket.on('fromServer', (_) => print(_));*/

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  setAndroidFireBase();
  print('User granted permission: ${settings.authorizationStatus}');
  FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
  _configureFCMListeners();
  await FirebaseMessaging.instance.setAutoInitEnabled(true);
  await FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message){
    if (message != null) {
      dynamic surveyId;
      surveyId = message.data["survey_id"];
      int? notificationType;
      notificationType = int.tryParse(message.data["notification_type"]);
      //notificationClickHandler(homeViewModel, surveyId, notificationType);
    }
  });
  fcmToken = await FirebaseMessaging.instance.getToken();
  log("FCMToken $fcmToken");
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
              create: (BuildContext context) => splashScreenProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => swipeProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => userProfileProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => InterestsProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => DistanceCheckProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => ChatScreenProvider()),
        ],
        child: GetMaterialApp(
            builder: (BuildContext context, Widget? widget) =>
                setFontSize(context, widget),
            themeMode: ThemeMode.system,
            navigatorObservers: [routeObserver],
            navigatorKey: navigatorKey,
            routes: AppRouteConfig.appRouter,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColor.appThemeMain,
                onSecondary: AppColor.appThemeDark,
                shadow: AppColor.appThemeDark,
                surfaceTint: AppColor.appThemeMiddle,
              ),
              useMaterial3: true,
            ),
            home: SplashScreen()),
      ),
    );
  }
}

Widget setFontSize(BuildContext context, Widget? widget) => MediaQuery(
  /// Setting font does not change with system font size
  data: MediaQuery.of(context)
      .copyWith(textScaler: const TextScaler.linear(1.1)),
  child: ScrollConfiguration(behavior: ScrollerBehavior(), child: widget!),
);

class ScrollerBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) => const ClampingScrollPhysics();
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails  scrollableDetails) => child;
}