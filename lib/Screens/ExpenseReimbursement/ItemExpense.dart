// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Model/ViewExpenseReimbursementModel.dart';
import 'package:grain_n_grace/Screens/ExpenseReimbursement/EditExpenseReimbursement.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/GeneralDateFormat.dart';

class ItemExpense extends StatelessWidget {
  ItemExpense({Key? key, required this.data}) : super(key: key);
  Message data;
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          print(data.approvalStatus);
        },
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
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
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 2),
                                    child: Text(
                                        data.approvalStatus
                                            .toString()
                                            .toUpperCase(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Poppins-Regular")),
                                  ),
                                ),
                                // data.approvalStatus.toString().toUpperCase() ==
                                //         "DRAFT"
                                //     ? GestureDetector(
                                //         onTap: () => Get.to(EditExpenseReimbursment(),arguments:"" ),
                                //         child: Container(
                                //           decoration: BoxDecoration(
                                //               color: Color(0xFFEDE7D1),
                                //               border: Border.all(
                                //                 color: Color(0xFF5546254D),
                                //               ),
                                //               borderRadius: BorderRadius.all(
                                //                   Radius.circular(20))),
                                //           child: Padding(
                                //             padding: const EdgeInsets.symmetric(
                                //                 horizontal: 10, vertical: 2),
                                //             child: Text("Edit",
                                //                 textAlign: TextAlign.center,
                                //                 style: TextStyle(
                                //                     color: Colors.black,
                                //                     fontSize: 13,
                                //                     fontWeight: FontWeight.bold,
                                //                     fontFamily:
                                //                         "Poppins-Regular")),
                                //           ),
                                //         ),
                                //       )
                                //     : Container()
                              ],
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
