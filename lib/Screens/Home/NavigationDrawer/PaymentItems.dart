import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPayment.dart';

import '../../../Resource/Strings.dart';
import '../../Entry/Entry.dart';
import '../../PaymentOutStanding/PaymentOutStanding.dart';

class PaymentItems extends StatelessWidget {
  const PaymentItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.to(Entry());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.entry,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(CollectionOfPayment());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewcollectionofpayment,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(PaymentOutStanding());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.paymentOtStanding,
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
