// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class CollectionOfPaymentCheque extends StatefulWidget {
  const CollectionOfPaymentCheque({Key? key}) : super(key: key);

  @override
  State<CollectionOfPaymentCheque> createState() =>
      _CollectionOfPaymentChequeState();
}

class _CollectionOfPaymentChequeState extends State<CollectionOfPaymentCheque> {
  String month_Controller = "Jan 2023";
  String month = '';
  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        month = DateFormat('yyyy-MM').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        month_Controller = DateFormat('MMM yyyy').format(d);
        print(month);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgGray,
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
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
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: ImageIcon(
                          AssetImage("lib/Assets/Images/calendar1.png"),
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
                  contentPadding: EdgeInsets.only(left: 20, right: 10),
                  fillColor: Color(0xffD9D9D9),
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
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
                  contentPadding: EdgeInsets.only(left: 20, right: 10),
                  fillColor: Colors.white,
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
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
                        TextSpan(text: "*", style: TextStyle(color: Colors.red))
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
                  contentPadding: EdgeInsets.only(left: 20, right: 10),
                  fillColor: Colors.white,
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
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
                  contentPadding: EdgeInsets.only(left: 20, right: 10),
                  fillColor: Colors.white,
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: Colors.grey.shade300)),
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
                  border: Border.all(color: Colors.grey.shade400, width: 1)),
              child: Row(
                children: [
                  InkWell(
                    onTap: (() {}),
                    child: Container(
                      margin: EdgeInsets.only(left: 5),
                      child: Image(
                        image: AssetImage("lib/Assets/Images/addPhoto.png"),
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
                        border: Border.all(color: Color(0xff554625), width: 2),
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
    );
  }
}
