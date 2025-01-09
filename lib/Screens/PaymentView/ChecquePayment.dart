import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/MySeperator.dart';

class ChequePayment extends StatelessWidget {
  const ChequePayment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Container(
          width: double.infinity,
          height: 45,
          margin: EdgeInsets.only(top: 10, left: 15, right: 15),
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          // margin: EdgeInsets.only(bottom:
          // 10),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(80)),
              border: Border.all(color: Colors.grey.shade300)),
          child: DropdownSearch<String>(
            popupProps: PopupProps.menu(
              showSelectedItems: true,
              showSearchBox: true,
              // textStyle: TextStyle(
              //     color: colorPrimary.withOpacity(0.7),
              //     fontSize: 12,
              //     fontFamily: 'Poppins-Regular',
              //     fontWeight: FontWeight.bold),
            ),
            items: const ["Grain N Grace", "Grain N Grace1", "Grain N Grace 3"],
            dropdownDecoratorProps: DropDownDecoratorProps(
              dropdownSearchDecoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                hintText: Strings.customerGroup,
                floatingLabelBehavior: FloatingLabelBehavior.never,
                hintStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 14.0,
                    fontFamily: "Poppins-Regular"),
              ),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: Image.asset(
                'lib/Assets/Images/upanddownarrow.png',
                height: 14,
                width: 14,
                color: Colors.grey.shade900,
              ),
            ),
            onChanged: print,
            selectedItem: Strings.distributerName1,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    // List<Images> prescriptions =
                    //     previousPrescriptionsList[index].images;
                    // if (persons[index].id == "") {
                    //   visible = false;
                    // } else {
                    //   visible = true;
                    // }

                    // final String bookingDateFormated =
                    // formatter.format(previousPrescriptionsList[index].createdAt);
                    return ExpansionTileCustom(
                      editClick: () {

                      },
                        headerBackgroundColor: Colors.white,
                        iconColor: Colors.black,
                        // ignore: sort_child_properties_last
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
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Text(Strings.customerName,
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
                                        child: Text("Customer A",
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
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Text(Strings.paymentAmount,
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
                                        child: Text("Amount",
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
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Text("Receivers email address",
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
                                        child: Text("email address",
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
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Text(Strings.remarks,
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
                                        child: Text("Remarks",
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
                                Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(left: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Image(
                                                image: AssetImage(
                                                    "lib/Assets/Images/cheque.png")),
                                          ],
                                        ),
                                      ),
                                      MySeparator(
                                        color: lineColor,
                                        height: 1,
                                      ),
                                      Container(
                                        height: 30,
                                        width: 70,
                                        margin:
                                            EdgeInsets.only(top: 10, bottom: 0),
                                        // width: double.infinity,
                                        alignment: Alignment.centerRight,
                                        decoration: BoxDecoration(
                                            color: colorPrimary,
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            border: Border.all(
                                                color: colorPrimary)),
                                        child: TextButton(
                                            child: Text(Strings.edit,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 11,
                                                    color: colorPrimary,
                                                    fontFamily:
                                                        'Poppins-Regular',
                                                    fontWeight:
                                                        FontWeight.normal)),
                                            style: ButtonStyle(
                                                backgroundColor:
                                                    MaterialStateProperty.all<
                                                            Color>(
                                                        lightprimaryColor),
                                                // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                foregroundColor:
                                                    MaterialStateProperty.all<
                                                        Color>(colorPrimary),
                                                fixedSize:
                                                    MaterialStateProperty.all(
                                                        const Size(70, 30)),
                                                shape: MaterialStateProperty.all<
                                                        RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          30.0),
                                                  // side: BorderSide(color: colorPrimary),
                                                ))),
                                            onPressed: () => {
                                                  // Navigator.pop(context)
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
                              padding: EdgeInsets.only(
                                  left: 10, right: 10, bottom: 0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Text(Strings.customerName,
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
                                    child: Text("Customer A",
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
                              padding: EdgeInsets.only(
                                  left: 10, right: 10, bottom: 0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Text(Strings.paymentAmount,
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
                                    child: Text("₹1000",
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
                  },
                  itemCount: 18,
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
