import 'dart:async';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mutex/mutex.dart';
import 'package:provider/provider.dart';
import 'package:swipe_and_type/Utils/extensions.dart';
import 'package:swipe_and_type/viewModel/cardSwipeProvider.dart';
import 'package:swipe_and_type/viewModel/distanceCheckProvider.dart';
import 'package:swipe_and_type/widgets/its_a_match_dialog.dart';
import '../../Utils/constants/colors.dart';
import '../../Utils/constants/lottie.dart';
import '../../Utils/constants/strings.dart';
import '../../viewModel/userProfileProvider.dart';
import '../../widgets/app_bar.dart';
import '../../widgets/zoom_drawer.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  var scaleCross = 1.0;
  List<DocumentSnapshot> document = [];
  swipeProvider splashProvider = swipeProvider();
  late String userGender;
  late List<dynamic> preferredGender;
  //var nearbyUsers;
  late final AnimationController _controller = AnimationController(
      vsync: this, duration: Duration(seconds: 2));
  List<Card> cards = [];
  List<Card> cardsCopy = [];
  List<String> idForAll = [];
  List<dynamic>? idsLiked = [];
  List<dynamic>? matchedUsers = [];
  List<dynamic>? idsSuperLiked = [];
  bool doOnes = false;
  final Mutex _mutex = Mutex();
  Timer? _timer;
  Future<List<DocumentSnapshot>>? closeUserss;

  @override
  void initState() {
    super.initState();
    var uid = FirebaseAuth.instance.currentUser;
    final provider = context.read<swipeProvider>();
    provider.cardsThere = true;
    fetchUser(uid, context).then((_) {
      closeUserss = closeUsers();
      print("th closeUserss ${closeUserss}");
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

    final CardSwiperController controller = CardSwiperController();
    var uid = FirebaseAuth.instance.currentUser!;
    return Consumer2<userProfileProvider, DistanceCheckProvider>(
      builder: (context, userprovider, distanceProvider, child) {
        idsLiked = userprovider.idsLiked;
        idsSuperLiked = userprovider.idsSuperLiked;
        if (userprovider.ownProfileDataObject.status == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
            ),
          );
        } else {
          return Scaffold(
            key: _scaffoldKey,
            appBar: AppBarNew(
              isTrailingVisible: true,
              fontSize: 55.sp,
              preferredSize: Size.fromHeight(100.h),
              systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: AppColor.appThemeLight),
              showBackButton: false,
              leading: Builder(
                builder: (context) {
                  return GestureDetector(
                      onTap: () {
                        z.toggle!();
                        debugPrint('Hello ${z.stateNotifier?.value.toString()}');
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 900),
                        child: RotationTransition(
                          turns: Tween(begin: 0.0, end: 0.25).animate(_controller),
                          child: CircleAvatar(
                            radius: 20,
                            key: ValueKey('avatar'),
                            backgroundImage: Image.network(userprovider.image).image,
                          ).applyPadding(left: 10.h),
                        ),
                      ));
                },
              ),
            ),
            body: FutureBuilder(
              future: closeUserss,
              builder: (BuildContext context, snapshot) {
                debugPrint("Future Builder Calledd");
                if (snapshot.connectionState == ConnectionState.waiting) {
                  print("waited for data");
                  return Center(
                    child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
                  );
                } else if (snapshot.hasData) {
                  if(doOnes == false){
                    print("has data");
                    cards.clear();
                    if(snapshot.data!.isNotEmpty && snapshot.data!.length >1){
                      for (var doc in snapshot.data!) {
                        for (int i = 0; i < distanceProvider.nearbyUsers['allUsers'].length; i++) {
                          if (doc['userId'] == distanceProvider.nearbyUsers['allUsers'][i][0]) {
                            buildUserCard(doc, distanceProvider.nearbyUsers['allUsers'][i][1]);
                            cards = cardsCopy;
                          }
                        }
                      }
                    }
                  }
                  return Consumer<swipeProvider>(
                    builder: (context, provider, child) {
                      debugPrint("SETTUP ${cards}");
                      if (cards.isEmpty || provider.cardsThere == false || cards.length <=1) {
                        if(doOnes ==false) {
                          _startTimer(uid);
                          doOnes = true;
                        }
                        return Center(
                          child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
                        );
                      }
                      return provider.cardsThere
                          ? Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 25.h),
                            child: CardSwiper(
                              isLoop: false,
                              controller: controller,
                              onSwipe: (int previousIndex, int? currentIndex, CardSwiperDirection direction) {
                                if (direction.name == 'left') {
                                  provider.scaleCross = 1.5;
                                } else if (direction.name == 'right') {
                                  provider.scaleCheck = 1.5;
                                  idsLiked!.add(idForAll[previousIndex]);
                                  FirebaseFirestore.instance.collection('users').doc(uid.uid).update({'like': idsLiked});
                                  for (var doc in document) {
                                    if (doc['userId'] == idForAll[previousIndex]) {
                                      for (String i in doc['like']) {
                                        debugPrint(" uid $uid , i $i");
                                        if (i == uid.uid) {
                                          distanceProvider.sendNotifications({
                                            "userId": "${uid.uid}",
                                            "likedUserId": "${doc['userId']}"
                                          });
                                          showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return ItsAMatchDialog(
                                                  imageUrl: doc['image_url'],
                                                  userImageUrl: userprovider.image,
                                                  name: doc['username'],
                                                );
                                              });
                                          matchedUsers?.add(idForAll[previousIndex]);
                                          FirebaseFirestore.instance.collection('users').doc(uid.uid).update({'matched': matchedUsers});
                                          provider.count++;
                                        }
                                      }
                                    }
                                  }
                                } else if (direction.name == 'top') {
                                  provider.scaleStar = 1.5;
                                  provider.starColor = Colors.yellow;
                                  idsSuperLiked!.add(idForAll[previousIndex]);
                                  FirebaseFirestore.instance.collection('users').doc(uid.uid).update({'superLike': idsSuperLiked});
                                }
                                return true;
                              },
                              onEnd: () {
                                document.clear();
                                provider.cardsThere = false;
                                provider.scaleStar = 1.0;
                                provider.scaleCross = 1.0;
                                provider.starColor = Colors.black;
                                provider.scaleCheck = 1.0;
                                _startTimer(uid);
                                idForAll.clear();
                              },
                              //onUndo: _onUndo,
                              backCardOffset: const Offset(20, 30),
                              cardsCount: cards.length,
                              cardBuilder: (context, index, percentThresholdX, percentThresholdY) => cards[index],
                            ),
                          ),
                          Positioned(
                            bottom: 10.h,
                            right: 30.w,
                            left: 30.w,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 20.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  AnimatedScale(
                                    scale: provider.scaleCross,
                                    onEnd: () {
                                      provider.scaleCross = 1;
                                    },
                                    duration: Duration(milliseconds: 200),
                                    child: FloatingActionButton(
                                      heroTag: Text(Strings.dislike),
                                      shape: CircleBorder(),
                                      backgroundColor: Colors.red,
                                      onPressed: () => controller.swipe(CardSwiperDirection.left),
                                      child: const Icon(Icons.close),
                                    ),
                                  ),
                                  AnimatedScale(
                                    scale: provider.scaleStar,
                                    onEnd: () {
                                      provider.scaleStar = 1;
                                      provider.starColor = Colors.black;
                                    },
                                    duration: Duration(milliseconds: 500),
                                    child: FloatingActionButton(
                                      heroTag: Text(Strings.superlike),
                                      shape: CircleBorder(),
                                      backgroundColor:
                                      AppColor.signInButtonColor,
                                      onPressed: () =>
                                          controller
                                              .swipe(CardSwiperDirection.top),
                                      child: Icon(
                                        Icons.star,
                                        color: provider.starColor,
                                      ),
                                    ),
                                  ),
                                  AnimatedScale(
                                    scale: provider.scaleCheck,
                                    onEnd: () {
                                      provider.scaleCheck = 1;
                                    },
                                    duration: Duration(milliseconds: 200),
                                    child: FloatingActionButton(
                                      heroTag: Text(Strings.like),
                                      shape: CircleBorder(),
                                      backgroundColor: Colors.green,
                                      onPressed: () => controller.swipe(CardSwiperDirection.right),
                                      child: const Icon(Icons.check),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                          : Center(
                        child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
                      );
                    },
                  );
                } else {
                  return Center(
                    child: Lottie.asset(LottieFile.loading, width: 200.w, height: 200.h),
                  );/*Center(
                    child: Text("No users found!"),
                  );*/
                }
              },
            ),
          );
        }
      },
    );
  }

  void _startTimer(uid) {
    if (_timer != null && _timer!.isActive) {
      return; // Timer already running, do not start another
    }
    debugPrint("Called");
    doOnes = true;
    final provider = context.read<DistanceCheckProvider>();
    final provider2 = context.read<swipeProvider>();

    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      fetchUser(uid, context).then((_) {
        debugPrint("Working");
        closeUserss = closeUsers();
        closeUserss?.then((users) async {
          if (users.isNotEmpty) {
            setState(() {
              // Clear the current cards list within setState
              cards.clear();
              cardsCopy.clear();
              idForAll.clear();
            });

            for (var doc in users) {
              debugPrint("Lorem");
              var userCard = await buildUserCard(doc, provider.nearbyUsers['allUsers'][0][1]);
              if (userCard != null) {
                setState(() {
                  cards.add(userCard);
                });
              }
            }

            if (cards.isNotEmpty && cards.length != 1) {
              debugPrint("Ipsum");
              setState(() {
                provider2.cardsThere = true;
              });
              timer.cancel();
            }
          } else {
            _controller.forward();
          }
        });
      });
    });
  }


/*  void _startTimer(uid) {
    if (_timer != null && _timer!.isActive) {
      return; // Timer already running, do not start another
    }
    debugPrint("Called");
    doOnes = true;
    final provider = context.read<DistanceCheckProvider>();
    final provider2 = context.read<swipeProvider>();
    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      fetchUser(uid, context).then((_) {
        debugPrint("Working");
        closeUserss = closeUsers();
        closeUserss?.then((users) async {
          if (users.isNotEmpty) {
            // Clear the current cards list
            cards.clear();
            cardsCopy.clear();
            // Build the user cards and add them to the list
            for (var doc in users) {
              debugPrint("Lorem");
              var userCard = await buildUserCard(doc, provider.nearbyUsers['allUsers'][0][1]);
              if (userCard != null) {
                cards.add(userCard);
                //cardsCopy.add(userCard);
              }
            }
            // Check if cards are available and update the state accordingly
            if (cards.isNotEmpty && cards.length !=1) {
              debugPrint("Ipsum");
              setState(() {
                provider2.cardsThere = true;
              });
              timer.cancel();
            }
            // Stop the timer and animation
            //_controller.stop();
          } else {
            _controller.forward();
          }
        });
      });
    });
  }*/

  /*void _startTimer() {
    final provider = context.read<DistanceCheckProvider>();
    final provider2 = context.read<swipeProvider>();
    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      fetchUser(uid, context).then((_) {
        closeUserss = closeUsers();
        closeUserss?.then((users) async {
          if (users.isNotEmpty) {
            //setState(() async {
            cards.clear();
            await users.map((doc) async =>await buildUserCard(doc, provider.nearbyUsers['allUsers'][0][1]));
            cards = List.from(cardsCopy);
            debugPrint("USERS CHECK : ${users.toString()}");
            debugPrint("CHECK Cards : ${cards.toString()}");
            if(cards.isNotEmpty){
              provider2.cardsThere = true;
            }
            //});
            timer.cancel();
            _controller.stop();
          } else {
            _controller.forward();
          }
        });
      });
    });
  }*/

  Future<Card?> buildUserCard(userData, double d) async {
    double dist = 0;
    if (d < 1) {
      dist = (d * 1000);
    }
    Card? placeholder;
    debugPrint("uSERid : ${userData['userId']}");
    /*if(idForAll.contains(userData['userId'])){
      return placeholder;
    }*/
    idForAll.add(userData['userId']);
    debugPrint("ID FOR ALL : ${idForAll.toString()}");
    Card singleCard =Card(
      //margin: EdgeInsets.symmetric(vertical: 90.h, horizontal: 10.w),
      elevation: 4,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13.sp),
            child: Image.network(
              userData['image_url'],
              //width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 20.h,
            left: 10.w,
            right: 10.w,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.25),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.sp),
                  topRight: Radius.circular(16.sp),
                  bottomLeft: Radius.circular(16.sp),
                  bottomRight: Radius.circular(16.sp),
                ),
              ),
              padding: EdgeInsets.all(5.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(' ${userData['username']}, ${userData['age']}',
                      style: GoogleFonts.robotoSlab(
                          fontSize: 26.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                  Text(
                    '${userData['Bio']}',
                    style: TextStyle(fontSize: 15.sp, color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ).applyPadding(left: 7.w),
                  /*SizedBox(
                    height: 3.h,
                  ),*/
                  Row(children: [
                    Icon(
                      Icons.location_on,
                      color: Colors.white,
                    ),
                    Text(
                        dist == 0
                            ? '${d.toInt()} km'
                            : '${dist.toInt()} meters',
                        style: TextStyle(fontSize: 15.sp, color: Colors.white))
                  ]),
                  SizedBox(height: 3.h),
                  Wrap(children: [
                    ...userData['Passion'].map<Widget>(
                          (passion) => FilterChip(
                        showCheckmark: false,
                        shape: StadiumBorder(),
                        label: Text(passion),
                        labelStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 15.sp),
                        backgroundColor: Colors.white,
                        onSelected: (bool value) {},
                      ).applyPadding(bottom: 2.h, right: 2.w, left: 2.w),
                    )
                  ])
                ],
              ),
            ),
          ),
        ],
      ),
    );
    cardsCopy.add(singleCard);
    return singleCard;
  }

  Future<void> fetchUser(uid, BuildContext context) async {
    debugPrint("FETCH USERS CALLED :");
    final userProvider = context.read<userProfileProvider>();
    await userProvider.getUserData(uid);
    final provider = await context.read<DistanceCheckProvider>();
    provider.nearbyUsers = await provider.getNearbyUsers({
      "idsLiked": userProvider.idsLiked,
      "idsSuperLiked": userProvider.idsSuperLiked,
      "userId": "${uid.uid}",
      "preferredGender": userProvider.selectedGender,
      "latitude": "${userProvider.latitude}",
      "longitude": "${userProvider.longitude}"
    });
    //debugPrint(provider.nearbyUsers['allUsers'][0][0].toString());
  }

  Future<List<DocumentSnapshot<Object?>>> closeUsers() async {
    document.clear();
    cards.clear();
    debugPrint(document.toString());
    final provider = context.read<DistanceCheckProvider>();
    debugPrint('NearbyUsers ${provider.nearbyUsers['allUsers'].toString()}');
    debugPrint(
        'NearbyUsers length ${provider.nearbyUsers['allUsers'].length.toString()}');

    Future<void> fetchDocument(String id, nearbyUser) async {
      debugPrint("Lets fetch documents $id");
      FirebaseFirestore instance = await FirebaseFirestore.instance;
      final snapshot = await instance.collection('users').doc(id).get();
      await _mutex.acquire();
      try {
        document.add(snapshot);
      } finally {
        _mutex.release();
      }
    }

    List<Future<void>> futures = [];
    int len = provider.nearbyUsers['allUsers'].length;
    for (int i = 0; i < len; i++) {
      debugPrint("The count- $count");
      debugPrint(provider.nearbyUsers['allUsers'][i][0]);
      futures.add(fetchDocument(provider.nearbyUsers['allUsers'][i][0],
          provider.nearbyUsers['allUsers'][i][1]));
    }

    await Future.wait(futures);

    debugPrint("DOCUMENT -> ${document.toString()}");
    print("FUTURES -> ${futures}");
    return document;
  }
}