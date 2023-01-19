import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Feedback/FeedbackScreen.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/NewPrimaryCustomer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/PrimaryCustomersListing.dart';

import '../../../Resource/Strings.dart';
import '../../SecondaryCustomer/NewSecondaryCustomer.dart';
import '../../SecondaryCustomer/SecondaryCustomersListing.dart';

class CustomerItems extends StatelessWidget {
  const CustomerItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.to(NewPrimaryCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.newPrimaryCustomer,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(NewSecondaryCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.newSecondaryCustomers,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(PrimaryCustomersListing());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewPrimaryCustomers,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(SecondaryCustomersListing());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewSecondaryCustomers,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(FeedbackScreen());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.feedback,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
