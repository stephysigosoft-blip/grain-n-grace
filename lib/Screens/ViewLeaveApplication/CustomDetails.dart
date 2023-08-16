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
      padding: const EdgeInsets.only(bottom: 15),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text("Leave type",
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
                      child: Text(leavetype,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular", fontSize: 13)),
                    ),
                  ]),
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
                      child: Text("Total leave days",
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
                      child: Text(totalleave,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular", fontSize: 13)),
                    ),
                  ]),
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
                      child: Text("From date",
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
                      child: Text(DateFormat("dd MMM yyyy").format(fromdate),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular", fontSize: 13)),
                    ),
                  ]),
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
                      child: Text("To date",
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
                      child: Text(DateFormat("dd MMM yyyy").format(todate),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular", fontSize: 13)),
                    ),
                  ]),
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
                      child: Text("Leave Reason",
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
                      child: Text(reason,
                          textAlign: TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular", fontSize: 13)),
                    ),
                  ]),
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
                              text: "                             : ",
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ]),
                  ),
                  Container(
                    width: 90,
                    height: 30,
                    decoration: BoxDecoration(
                        color: status == "Approved"
                            ? Color(0xffBCFFCB)
                            : status == "Open"
                                ? Color.fromARGB(255, 120, 198, 227)
                                : Color(0xffFFBCBC),
                        borderRadius: BorderRadius.circular(100)),
                    child: Center(
                        child: Text(status == "Open" ? "Pending" : status,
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
