import 'package:flutter/material.dart';
import 'package:grain_n_grace/Resource/Strings.dart';

import '../../Model/CustomerListModel.dart';
import '../../Resource/colors.dart';
import '../Widgets/MySeperator.dart';
import 'CustomerExpansionTileCustom.dart';

class CustomerListItem extends StatelessWidget {
  final CustomerListData data;
  const CustomerListItem({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomerExpansionTileCustom(
        headerBackgroundColor: Colors.white,
        iconColor: Colors.black,
        children: [
          Container(
            alignment: Alignment.topLeft,
            color: Colors.white,
            padding: EdgeInsets.only(bottom: 10, top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.territory,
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
                        child: Text(data.territory,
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
                SizedBox(
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.primaryAddress,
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
                        child: Text(data.primaryAddress,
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
                SizedBox(
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.primaryphonenumber,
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
                        child: Text(data.mobileNo,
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
                SizedBox(height: 15),
                // Container(
                //   padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Expanded(
                //         flex: 1,
                //         child: Text(Strings.customerName,
                //             style: TextStyle(
                //                 color: Colors.grey.shade600,
                //                 fontSize: 13,
                //                 fontWeight: FontWeight.normal,
                //                 fontFamily: "Poppins-Regular")),
                //       ),
                //       Text(" : ",
                //           style: TextStyle(
                //               color: Colors.black,
                //               fontSize: 13,
                //               fontWeight: FontWeight.normal,
                //               fontFamily: "Poppins-Regular")),
                //       SizedBox(
                //         width: 5,
                //       ),
                //       Expanded(
                //         flex: 1,
                //         child: Text(data.customerName,
                //             textAlign: TextAlign.start,
                //             style: TextStyle(
                //                 color: Colors.black,
                //                 fontSize: 13,
                //                 fontWeight: FontWeight.bold,
                //                 fontFamily: "Poppins-Regular")),
                //       ),
                //     ],
                //   ),
                // ),
                // SizedBox(
                //   height: 15,
                // ),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.shopAddress,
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
                        child: Text("Address",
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
                SizedBox(
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.phonenumber,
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
                        child: Text("1234567890",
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
                SizedBox(height: 15),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.location,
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
                        child: Text("Location",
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
                SizedBox(
                  height: 15,
                ),
                MySeparator(
                  color: lineColor,
                  height: 1,
                ),
              ],
            ),
          )
        ],
        title: Container(
            child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Text(Strings.distributor_name,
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
                    flex: 3,
                    child: Text(data.customerName,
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
            SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Text(Strings.customer_group,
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
                    flex: 3,
                    child: Text(data.customerGroup,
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
          ],
        )));
  }
}
