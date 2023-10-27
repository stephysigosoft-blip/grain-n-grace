// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:grain_n_grace/Model/ViewExpenseReimbursementModel.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/GeneralDateFormat.dart';

class ItemExpense extends StatelessWidget {
  ItemExpense({Key? key, required this.data}) : super(key: key);
  Message data;
  @override
  Widget build(BuildContext context) {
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
                          child: Text(Strings.month,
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
                          child: Text(
                              getFormattedDate(data.postingDate.toString()),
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
                          child: Text(Strings.totalamount,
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
                          child: Text("₹" + data.grandTotal.toString(),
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
                  Container(
                    padding: EdgeInsets.only(left: 10, right: 10, bottom: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(Strings.status,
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
                            child: Container(
                              margin: EdgeInsets.only(right: 35),
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  color: data.approvalStatus
                                              .toString()
                                              .toUpperCase() ==
                                          "APPROVED"
                                      ? lightgreen
                                      : lightred,
                                  border: Border.all(
                                    color: data.approvalStatus
                                                .toString()
                                                .toUpperCase() ==
                                            "APPROVED"
                                        ? lightgreen
                                        : lightred,
                                  ),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              child: Text(
                                  data.approvalStatus.toString().toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins-Regular")),
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
