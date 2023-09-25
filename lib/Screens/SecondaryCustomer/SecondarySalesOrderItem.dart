import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/SecondaryCustomer/EditSecondarySalesOrder.dart';

import '../../Model/SecondarySalesOrderModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../PaymentView/CustomList.dart';
import '../Widgets/MySeperator.dart';

class SecondarySalesOrderItem extends StatelessWidget {
  final SecondarySalesOrder data;

  const SecondarySalesOrderItem({Key? key, required this.data})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ExpansionTileCustom(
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
                        child: Text(Strings.quantity,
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
                        child: Text(data.qty,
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
                        child: Text(Strings.rate,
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
                        child: Text("₹${data.rate}",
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
                        child: Text(Strings.basic_amount,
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
                        child: Text("₹${data.basicAmount}",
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
                        child: Text(Strings.tax,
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
                        child: Text("${data.itemTaxTemplate}",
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
                        child: Text(Strings.final_amount,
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
                        child: Text("₹${data.finalAmount}",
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
                        child: Text(Strings.scheme_discount,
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
                        child: Text("₹${data.discountAmount}",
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
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  SizedBox(
                    height: 10,
                  ),
                  MySeparator(
                    color: lineColor,
                    height: 1,
                  ),
                  Container(
                    height: 30,
                    width: 70,
                    margin: EdgeInsets.only(top: 10, bottom: 0),
                    // width: double.infinity,
                    alignment: Alignment.centerRight,
                    decoration: BoxDecoration(
                        color: colorPrimary,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: colorPrimary)),
                    child: TextButton(
                        child: Text(Strings.edit,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 11,
                                color: colorPrimary,
                                fontFamily: 'Poppins-Regular',
                                fontWeight: FontWeight.normal)),
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                                lightprimaryColor),
                            // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                            foregroundColor:
                                MaterialStateProperty.all<Color>(colorPrimary),
                            fixedSize:
                                MaterialStateProperty.all(const Size(70, 30)),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                              // side: BorderSide(color: colorPrimary),
                            ))),
                        onPressed: () => {
                              Get.to(() =>
                                  EditSecondarySalesOrder(salesData: data))
                            }),
                  ),
                ]),
              ],
            ),
          )
        ],
        title: Container(
            child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                    flex: 4,
                    child: Text(Strings.item_code,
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
                    child: Text(data.itemCode,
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
                    child: Text(Strings.item_name,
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
                    child: Text(data.itemName,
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

            // MySeparator(
            //   color: lineColor,
            //   height: 1,
            // ),
          ],
        )));
  }
}
