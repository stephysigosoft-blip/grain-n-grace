// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class CollectionOfPaymentCheque extends StatelessWidget {
  const CollectionOfPaymentCheque({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) => Scaffold(
              appBar: AppBar(
                backgroundColor: colorPrimary,
                titleSpacing: 0,
                elevation: 1,
                centerTitle: false,
                leading: InkWell(
                  onTap: () {
                    Navigator.of(context).pop(true);
                  },
                  child: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  Strings.collectionOfPayment,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.bold),
                ),
                actions: [
                  InkWell(
                    onTap: () {
                      // Navigator.of(context).push(MaterialPageRoute(
                      //   builder: (context) => NotificationsListing(),
                      // ));
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 15),
                      child: Image.asset(
                        'lib/Assets/Images/bell.png',
                        width: 25,
                        height: 25,
                      ),
                    ),
                  )
                ],
              ),
              backgroundColor: bgGray,
              body: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Strings.paymentby,
                              style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                                fontSize: 14,
                              ),
                            ),
                            InkWell(
                              onTap: (() {}),
                              child: Container(
                                margin: EdgeInsets.only(left: 30),
                                width: 100,
                                height: 40,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(
                                        color: Color(0xff554625), width: 2),
                                    color: Colors.white),
                                child: Center(
                                  child: Text(
                                    Strings.cash,
                                    style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff554625),
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: (() {}),
                              child: Container(
                                width: 100,
                                height: 40,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color(0xff554625)),
                                child: Center(
                                  child: Text(
                                    Strings.cheque,
                                    style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 45,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: Colors.grey.shade300)),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 5),
                          child: TextField(
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: Strings.date,
                                hintStyle: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14),
                                suffixIcon: InkWell(
                                  onTap: () {},
                                  child: ImageIcon(
                                    AssetImage(
                                        "lib/Assets/Images/calendar1.png"),
                                    color: Colors.grey.shade900,
                                  ),
                                )),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 45,
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(left: 20, right: 10),
                            fillColor: Color(0xffD9D9D9),
                            filled: true,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            border: InputBorder.none,
                            label: RichText(
                                text: TextSpan(
                                    text: Strings.clientName,
                                    style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 14),
                                    children: [
                                  // ignore: prefer_const_constructors
                                  TextSpan(
                                      text: "*",
                                      // ignore: prefer_const_constructors
                                      style: TextStyle(color: Colors.red))
                                ])),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 45,
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(left: 20, right: 10),
                            fillColor: Colors.white,
                            filled: true,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            border: InputBorder.none,
                            label: RichText(
                                text: TextSpan(
                                    text: Strings.paymentAmount,
                                    style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 14),
                                    children: [
                                  TextSpan(
                                      text: "*",
                                      style: TextStyle(color: Colors.red))
                                ])),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 45,
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(left: 20, right: 10),
                            fillColor: Colors.white,
                            filled: true,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            border: InputBorder.none,
                            label: RichText(
                                text: TextSpan(
                                    text: Strings.reciversemail,
                                    style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 14),
                                    children: [
                                  // TextSpan(
                                  //     text: "*", style: TextStyle(color: Colors.red))
                                ])),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 45,
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(left: 20, right: 10),
                            fillColor: Colors.white,
                            filled: true,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            border: InputBorder.none,
                            label: RichText(
                                text: TextSpan(
                                    text: Strings.remarks,
                                    style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 14),
                                    children: [
                                  // TextSpan(
                                  //     text: "*", style: TextStyle(color: Colors.red))
                                ])),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: MediaQuery.of(context).size.width,
                        height: 100,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.grey.shade400, width: 1)),
                        child: Row(
                          children: [
                            InkWell(
                              onTap: (() {}),
                              child: Container(
                                margin: EdgeInsets.only(left: 5),
                                child: Image(
                                  image: AssetImage(
                                      "lib/Assets/Images/addPhoto.png"),
                                  width: 80,
                                  height: 80,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Text(
                              Strings.takeSnapshotCheque,
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  fontSize: 13,
                                  color: Colors.grey.shade800,
                                  fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 170,
                              height: 40,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: Color(0xff554625), width: 2),
                                  color: Colors.white),
                              child: Center(
                                child: Text(
                                  Strings.cancel,
                                  style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff554625),
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 170,
                              height: 40,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Color(0xff554625)),
                              child: Center(
                                child: Text(
                                  Strings.submit,
                                  style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ));
  }
}
