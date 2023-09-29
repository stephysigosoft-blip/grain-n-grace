// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:grain_n_grace/Model/PaymentCustomerModel.dart';
import 'package:intl/intl.dart';

import '../../Model/PaymentCustomerModel.dart' as PaymentCustomerModel;
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/GeneralDateFormat.dart';

class ItemLogs extends StatelessWidget {
  ItemLogs( {Key? key, required this.message});
  PaymentCustomerModel.Message message;

  @override
  Widget build(BuildContext context) {
   var inputFormatDate = DateFormat("yyy-MM-dd");
   var outputFormatDate = DateFormat("dd MMM yyyy");
   var date = outputFormatDate.format(message.postingDate);
    return InkWell(
        onTap: () {},
        child: Container(
            margin: EdgeInsets.only(top: 5),
            child: Card(
              elevation: 2,
              shadowColor: Colors.black,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.only(
                        left: 10, right: 10, bottom: 10, top: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(Strings.date,
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: "Poppins-Regular")),
                        ),
                        Text(" : ",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.normal,
                                fontFamily: "Poppins-Regular")),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(date,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Poppins-Regular")),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(
                  //   height: 5,
                  // ),
                  Container(
                    padding: EdgeInsets.only(left: 10, right: 10, bottom: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(Strings.paymentamount,
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: "Poppins-Regular")),
                        ),
                        Text(" : ",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.normal,
                                fontFamily: "Poppins-Regular")),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          flex: 1,
                          child: Text("₹" + message.paidAmount.toString(),
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,

                              )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
