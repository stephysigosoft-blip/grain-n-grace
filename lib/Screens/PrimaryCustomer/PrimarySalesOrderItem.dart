import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:grain_n_grace/Model/ViewSalesOrderModel.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../PaymentView/CustomList.dart';
import '../Widgets/MySeperator.dart';
import 'EditPrimarySalesOrder.dart';

class SalesOrderItem extends StatefulWidget {
  final SalesData salesData;
  SalesOrderItem({
    Key? key,
    required this.salesData,
  }) : super(key: key);

  @override
  State<SalesOrderItem> createState() => _SalesOrderItemState();
}

class _SalesOrderItemState extends State<SalesOrderItem> {
  bool expansionStatus = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTileCustom(
        headerBackgroundColor: Colors.white,
        iconColor: Colors.black,
        onExpansionChanged: (value) {
          expansionStatus = value;
          setState(() {});
        },
        title: Column(
          children: [
            const SizedBox(
              height: 15,
            ),
            Container(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                    child: Text(widget.salesData.itemCode,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins-Regular")),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                    child: Text(widget.salesData.itemName,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins-Regular")),
                  ),
                ],
              ),
            ),
            expansionStatus == false
                ? Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      MySeparator(
                        color: lineColor,
                        height: 1,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          height: 30,
                          width: 70,
                          margin: const EdgeInsets.only(top: 10, bottom: 0),
                          // width: double.infinity,
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                              color: colorPrimary,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colorPrimary)),
                          child: TextButton(
                              style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          lightprimaryColor),
                                  foregroundColor:
                                      MaterialStateProperty.all<Color>(
                                          colorPrimary),
                                  fixedSize: MaterialStateProperty.all(
                                      const Size(70, 30)),
                                  shape: MaterialStateProperty.all<
                                          RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ))),
                              onPressed: () => {
                                    Get.to(() => EditPrimarySalesOrder(
                                          salesData: widget.salesData,
                                        ))
                                  },
                              child: const Text(Strings.edit,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: colorPrimary,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.normal))),
                        ),
                      )
                    ],
                  )
                : Container(),
          ],
        ),
        children: [
          Container(
            alignment: Alignment.topLeft,
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 10, top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                  const EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.brandName,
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
                        flex: 1,
                        child: Text(widget.salesData.brand.toString()??"",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ), Container(
                  padding:
                  const EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.sampleOrderPackagingFees,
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
                        flex: 1,
                        child: Text(widget.salesData.packagingSize.toString()??"",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text(widget.salesData.qty.toString(),
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text("₹${widget.salesData.rate.toString()}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text(
                            "₹${widget.salesData.basicAmount.toString()}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text(
                            widget.salesData.itemTaxTemplate != 'null'
                                ? widget.salesData.itemTaxTemplate
                                : "Not provided",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text("₹${widget.salesData.finalAmount}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                        flex: 1,
                        child: Text("₹${widget.salesData.discountAmount}",
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins-Regular")),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 0),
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
                          flex: 1,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                color: widget.salesData.status.toUpperCase() ==
                                        "TO DELIVER AND BILL"
                                    ? lightblue
                                    : lightgreen,
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(20))),
                            child: Text(widget.salesData.status.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color:
                                        widget.salesData.status.toUpperCase() ==
                                                "TO DELIVER AND BILL"
                                            ? Colors.white
                                            : Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Poppins-Regular")),
                          )),
                    ],
                  ),
                ),
                expansionStatus == false
                    ? Container()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                            const SizedBox(
                              height: 10,
                            ),
                            const MySeparator(
                              color: lineColor,
                              height: 1,
                            ),
                            Container(
                              height: 30,
                              width: 70,
                              margin: const EdgeInsets.only(top: 10, bottom: 0),
                              // width: double.infinity,
                              alignment: Alignment.centerRight,
                              decoration: BoxDecoration(
                                  color: colorPrimary,
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: colorPrimary)),
                              child: TextButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all<Color>(
                                              lightprimaryColor),
                                      foregroundColor:
                                          MaterialStateProperty.all<Color>(
                                              colorPrimary),
                                      fixedSize: MaterialStateProperty.all(
                                          const Size(70, 30)),
                                      shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0),
                                      ))),
                                  onPressed: () => {
                                        Get.to(() => EditPrimarySalesOrder(
                                              salesData: widget.salesData,
                                            ))
                                      },
                                  child: const Text(Strings.edit,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: colorPrimary,
                                          fontFamily: 'Poppins-Regular',
                                          fontWeight: FontWeight.normal))),
                            ),
                          ]),
              ],
            ),
          )
        ]);
  }
}
