// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grain_n_grace/Controllers/TabsController.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPaymentCash.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPaymentCheque.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: CollectionOfPayment(),
  ));
}

class CollectionOfPayment extends StatelessWidget {
  const CollectionOfPayment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MyTabController myTabController = Get.put(MyTabController());
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
        appBar: AppBar(
          backgroundColor: colorPrimary,
          titleSpacing: 0,
          elevation: 1,
          centerTitle: false,
          leading: InkWell(
            onTap: () {
              Navigator.of(context).pop(true);
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),
          title: Text(
            Strings.collectionOfPayment,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold),
          ),
          actions: [
            InkWell(
              onTap: () {
                // Navigator.of(context).push(MaterialPageRoute(
                //   builder: (context) => NotificationsListing(),
                // ));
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
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 80,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: 10),
                              width: 100,
                              height: 40,
                              child: Text(
                                Strings.paymentby,
                                style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade800,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 0),
                              width: 240,
                              height: 40,
                              child: TabBar(
                                  labelPadding: EdgeInsets.only(
                                    left: 20,
                                  ),
                                  indicator: BoxDecoration(
                                      color: colorPrimary,
                                      borderRadius: BorderRadius.circular(100)),
                                  indicatorColor: Colors.white,
                                  indicatorPadding: EdgeInsets.only(left: 20),
                                  labelColor: Colors.white,
                                  unselectedLabelColor: colorPrimary,
                                  controller: myTabController.controller,
                                  labelStyle: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                  tabs: myTabController.myTabs),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: TabBarView(
                      controller: myTabController.controller,
                      children: [
                        CollectionOfPaymentCash(),
                        CollectionOfPaymentCheque(),
                        Container(
                          color: Colors.deepPurple,
                        )
                      ]),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
