import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/InternetAvailability.dart';
import '../../Utils/Utils.dart';
import 'NotificationItem.dart';

class NotificationsListing extends StatefulWidget {
  const NotificationsListing({Key? key}) : super(key: key);
  static String routeName = '/notifications';

  @override
  State<NotificationsListing> createState() => _NotificationsListingState();
}

class _NotificationsListingState extends State<NotificationsListing> {
  bool _isLoading = true;
  List data = [];
  // List<Upcoming> todaysConsultationsList = [];
  // List<Upcoming> tomorrowConsultationsList = [];

  void initState() {
    // TODO: implement initState

    InternetAvailability().then((intenet) {
      if (intenet != null && intenet) {
        // getViewAllBookings();
      } else {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => NoInternetConnection()),
        // );
      }
    });

    super.initState();
  }

  // getViewAllBookings() async {
  //   try {
  //     // EasyLoading.show();
  //     todaysConsultationsList.clear();
  //     tomorrowConsultationsList.clear();
  //     BookingViewAllModel _requests = await HomeServices.getViewAllBookings();
  //     setState(() {
  //       print(_requests.status);
  //       final now = DateTime.now();
  //       final today = DateTime(now.year, now.month, now.day);
  //       final tomorrow = DateTime(now.year, now.month, now.day + 1);
  //       log("today "+today.toString());
  //       if (_requests.status == "true") {
  //         for(int i=0;i<_requests.data.upcoming.length;i++){
  //           final dateToCheck = _requests.data.upcoming.elementAt(i).bookingDate;
  //           final aDate = DateTime(dateToCheck.year, dateToCheck.month, dateToCheck.day);
  //
  //           if(aDate == today) {
  //             log("bookingdate "+aDate.toString());
  //             todaysConsultationsList.add(_requests.data.upcoming.elementAt(i));
  //           }else if(aDate == tomorrow) {
  //             tomorrowConsultationsList.add(_requests.data.upcoming.elementAt(i));
  //           }
  //         }
  //
  //       } else {
  //         showToast(_requests.message);
  //       }
  //       _isLoading =false;
  //     });
  //     // EasyLoading.dismiss();
  //   } catch (e) {
  //     _isLoading = false;
  //     // showErrorMessage(e);
  //     // EasyLoading.dismiss();
  //     setState(() {
  //
  //     });
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorPrimary,
        titleSpacing: 0,
        elevation: 1,
        centerTitle: false,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
        title: Text(
          Strings.notifications,
          style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins-Regular',
              fontWeight: FontWeight.bold),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.to(NotificationsListing());
            },
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Image.asset(
                'lib/Assets/Images/bell.png',
                width: 25,
                height: 25,
              ),
            ),
          )
        ],
      ),
      backgroundColor: bgGray,
      body: data.isEmpty
          ? Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 90, bottom: 20),
                    child: Image.asset(
                      'lib/Assets/Images/nonotification.png',
                      width: 200,
                      height: 200,
                    ),
                  ),
                  Text("No Notifications",
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          fontFamily: "Poppins-Regular"))
                ],
              ),
            )
          // _isLoading
          //     ?  Container(
          //     color: Colors.white,
          //     child:Center(
          //       child: CircularProgressIndicator(
          //         color: colorPrimary,
          //       ),
          //     ))
          //     :
          : SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Container(
                margin: EdgeInsets.all(15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    // todaysConsultationsList.length==0?Container():
                    const Text("Today",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins-Regular")),

                    // todaysConsultationsList.length==0?Container():
                    ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return NotificationItem();
                      },
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // tomorrowConsultationsList.length==0?Container():
                    const Text("Yesterday",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins-Regular")),

                    ListView.builder(
                      itemCount: 2,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return NotificationItem();
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
