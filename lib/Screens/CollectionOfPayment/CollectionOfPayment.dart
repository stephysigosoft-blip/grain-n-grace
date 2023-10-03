// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grain_n_grace/Controllers/PaymentController.dart';
import 'package:grain_n_grace/Controllers/TabsController.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPaymentCash.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPaymentCheque.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class CollectionOfPayment extends StatelessWidget {
  const CollectionOfPayment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MyTabController myTabController = Get.put(MyTabController());
    PaymentController paymentController = Get.put(PaymentController());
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: 10),
                              padding: EdgeInsets.only(top: 10),
                              width: 90,
                              height: 40,
                              child: Text(
                                Strings.paymentby,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade800,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 0),
                              width: 230,
                              height: 40,
                              child: TabBar(
                                onTap: (index) {


                                },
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
                                    fontSize: 13,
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
