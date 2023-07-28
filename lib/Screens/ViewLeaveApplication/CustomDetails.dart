import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:intl/intl.dart';

class CustomDetails extends StatelessWidget {
  final String leavetype;
  final String totalleave;
  final DateTime fromdate;
  final DateTime todate;
  final String reason;
  final String status;
  const CustomDetails(
      {Key? key,
      required this.leavetype,
      required this.totalleave,
      required this.fromdate,
      required this.todate,
      required this.reason,
      required this.status})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: MediaQuery.of(context).size.width,
        height: 230,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                        text: "Leave Type",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 13,
                            color: Colors.grey.shade600),
                        children: [
                          TextSpan(
                              text: "                    :  ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  Text(leavetype,
                      style: TextStyle(
                          fontFamily: "Poppins-Regular", fontSize: 13))
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text("Strings.item_name",
                          style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                              fontWeight: FontWeight.normal,
                              fontFamily: "Poppins-Regular")),
                    ),
                    const Text(" : ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.normal,
                            fontFamily: "Poppins-Regular")),
                    const SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      flex: 3,
                      child: Text("salesData.itemName",
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins-Regular")),
                    ),
                  ]),
              // child: Row(
              //   children: [
              //     RichText(
              //       text: TextSpan(
              //           text: "Total Leave Days",
              //           style: TextStyle(
              //               fontFamily: "Poppins-Regular",
              //               fontSize: 13,
              //               color: Colors.grey.shade600),
              //           children: [
              //             TextSpan(
              //                 text: "          :  ",
              //                 style: TextStyle(
              //                     fontWeight: FontWeight.bold))
              //           ]),
              //     ),
              //     Text(totalleave,
              //         style: TextStyle(
              //             fontFamily: "Poppins-Regular", fontSize: 13))
              //   ],
              // ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                        text: "From Date",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 13,
                            color: Colors.grey.shade600),
                        children: [
                          TextSpan(
                              text: "                      :  ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  Text(DateFormat("dd MMM yyyy").format(fromdate),
                      style: TextStyle(
                          fontFamily: "Poppins-Regular", fontSize: 13))
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                        text: "To Date",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 13,
                            color: Colors.grey.shade600),
                        children: [
                          TextSpan(
                              text: "                           :  ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  Text(DateFormat("dd MMM yyyy").format(todate),
                      style: TextStyle(
                          fontFamily: "Poppins-Regular", fontSize: 13))
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                        text: "Leave Reason",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 13,
                            color: Colors.grey.shade600),
                        children: [
                          TextSpan(
                              text: "                : ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  SizedBox(
                    height: 80,
                    width: 100,
                    child: Text(
                      reason,
                      style: TextStyle(
                          fontFamily: "Poppins-Regular", fontSize: 13),
                      maxLines: 5,
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                        text: "Status",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 13,
                            color: Colors.grey.shade600),
                        children: [
                          TextSpan(
                              text: "                              : ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  Container(
                    width: 90,
                    height: 30,
                    decoration: BoxDecoration(
                        color:
                            status == "Approved" ? Colors.amber : Colors.blue,
                        borderRadius: BorderRadius.circular(100)),
                    child: Center(
                        child: Text(status,
                            style: TextStyle(
                                color: Colors.grey.shade900,
                                fontFamily: "Poppins-Regular",
                                fontWeight: FontWeight.w600,
                                fontSize: 12))),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
