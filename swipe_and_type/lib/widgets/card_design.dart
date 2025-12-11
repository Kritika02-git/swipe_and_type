import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swipe_and_type/Utils/extensions.dart';

class CardDesignScreen extends StatefulWidget {
  @override
  _CardDesignScreenState createState() => _CardDesignScreenState();
}

class _CardDesignScreenState extends State<CardDesignScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    var uid = FirebaseAuth.instance.currentUser!;
    return Scaffold(
      appBar: AppBar(
        title: Text('Swipe and Type'),
      ),
      body: FutureBuilder<DocumentSnapshot>(
        future: _firestore
            .collection('users')
            .doc(uid.uid)
            .get(), // Replace 'userID' with the actual user ID
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          /*if (!snapshot.hasData) {
            return Center(child: Text('User not found'));
          }*/

          var userData = snapshot.data?.data() as Map<String, dynamic>;

          return Center(
              child: buildUserCard(
                  userData) /*Draggable(
              feedback: _buildUserCard(userData),
              childWhenDragging: Container(),
              child: _buildUserCard(userData),
              onDragEnd: (dragDetails) {
                if (dragDetails.offset.dx > 100) {
                  print('Swiped right');
                } else if (dragDetails.offset.dx < -100) {
                  print('Swiped left');
                }
              },
            ),*/
              );
        },
      ),
    );
  }

  Widget buildUserCard(Map<String, dynamic> userData) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    userData['image_url'],
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 30.h,
            left: 20.w,
            right: 20.w,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                //crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(' ${userData['username']}, ${userData['age']} \n',
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                  Text('${userData['Bio']}',
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                  SizedBox(height: 8),
                  ...userData['Passion'].map<Widget>(
                    (passion) => FilterChip(
                      showCheckmark: false,
                      shape: StadiumBorder(),
                      label: Text(passion),
                      labelStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 18.sp),
                      backgroundColor: Colors.white,
                      onSelected: (bool value) {},
                    ).applyPadding(
                        top: 5.h, bottom: 5.h, right: 5.w, left: 5.w),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
