import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/PaymentOutstandingController.dart';
import 'package:grain_n_grace/Model/PaymentOutstandingModel.dart' as paymentModel;

import '../../Resource/Strings.dart';

class AmountsTile extends StatelessWidget {
   AmountsTile({ Key? key,required this.data});
  final paymentModel.Message data;


  @override
  Widget build(BuildContext context) {
    String amount = '';
    print("Outstanding Amount :" + data.outstandingAmount.toString());
    if(data.outstandingAmount == 0.0) {
      amount = "0";
    }
    else {
      amount = data.outstandingAmount.toString();
    }
    return GetBuilder<PaymentOutstandingController>(
      init: PaymentOutstandingController(),
        initState: (_){},
        builder:(controller) {
        return  controller.message.length == 0?
        Center(
          child: Text("No Payment Outstanding Report",
            style: TextStyle(
                color: Colors.black
            ),),
        ):
          Container(
          margin: EdgeInsets.symmetric(horizontal: 15),
          width: MediaQuery.of(context).size.width,
          height: 65,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200),
              color: Colors.white),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.only(left: 10),
                child: Text(
                  data.ageingRange,
                  style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.only(left: 10),
                child: RichText(
                    text: TextSpan(
                        text: Strings.outStandingAmount,
                        style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          color: Colors.grey.shade700,
                          fontSize: 11,
                        ),
                        children: [
                          TextSpan(
                              text: "       :",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade900)),
                          TextSpan(text: "   "),
                          TextSpan(
                              text: "₹ " + amount,
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade800))
                        ])),
              ),
            ],
          ),
        );
        });
  }
}
