// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/PaymentView/ChecquePayment.dart';
import 'package:grain_n_grace/Screens/PaymentView/CustomList.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/TabsController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../PrimaryCustomer/Person.dart';
import '../Widgets/MySeperator.dart';

import '../Notifications/NotificationsListing.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: PaymentView(),
  ));
}

class PaymentView extends StatefulWidget {
  const PaymentView({Key? key}) : super(key: key);

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  MyTabController myTabController = Get.put(MyTabController());
  @override
  void initState() {
    super.initState();

    persons.add(Person(
        id: "1",
        name: "Hari Prasad Chaudhary",
        phone: "9812122233",
        address: "Kathmandu, Nepal"));
    persons.add(Person(
        id: "2",
        name: "Krishna Karki",
        phone: "9812122244",
        address: "Pokhara, Nepal"));
  }

  List<Person> persons = [];
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
            Strings.paymentView,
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
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: Column(
              children: [
                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Strings.paymentby,
                              style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                                fontSize: 14,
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
                    ],
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: TabBarView(
                      controller: myTabController.controller,
                      children: [
                        ChequePayment(),
                        ChequePayment(),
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
