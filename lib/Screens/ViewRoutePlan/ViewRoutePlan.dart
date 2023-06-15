import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/RouteplanController.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/CustomRoutes.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class ViewRRoutePlan extends StatelessWidget {
   ViewRRoutePlan({Key? key}) : super(key: key);
  RouteplanController routeplanController=Get.put(RouteplanController());

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
        backgroundColor: bgGray,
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
          title: const Text(
            Strings.viewRoutPlan,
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
                margin: const EdgeInsets.only(right: 15),
                child: Image.asset(
                  'lib/Assets/Images/bell.png',
                  width: 25,
                  height: 25,
                ),
              ),
            )
          ],
        ),
        body: Obx(
            () => routeplanController.isLoading.value
                ? Center(
                    child: CircularProgressIndicator(
                      color: colorPrimary,
                    ),
                  )
                :Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Container(
                height: 335,
                margin: EdgeInsets.symmetric(horizontal: 15),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          RichText(
                              text: TextSpan(
                                  text: "Name Of Associate",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13),
                                  children: [
                                TextSpan(
                                  text: "         :",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                              ])),
                          SizedBox(
                            width: 15,
                          ),
                          Text(
                            "Assosciate A",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Colors.grey.shade700,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          RichText(
                              text: TextSpan(
                                  text: "From Date",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13),
                                  children: [
                                TextSpan(
                                  text: "                          :",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                              ])),
                          SizedBox(
                            width: 15,
                          ),
                          Text(
                            "6 July 2022",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Colors.grey.shade700,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          RichText(
                              text: TextSpan(
                                  text: "To Date",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13),
                                  children: [
                                TextSpan(
                                  text: "                               :",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                              ])),
                          SizedBox(
                            width: 15,
                          ),
                          Text(
                            "11 July 2022",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Colors.grey.shade700,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          RichText(
                              text: TextSpan(
                                  text: "Created Date",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13),
                                  children: [
                                TextSpan(
                                  text: "                    :",
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                              ])),
                          SizedBox(
                            width: 15,
                          ),
                          Text(
                            "6 July 2022",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Colors.grey.shade700,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    CustomRouts()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      )
    );
  }
}
