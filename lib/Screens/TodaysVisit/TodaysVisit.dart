// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class TodaysVisit extends StatefulWidget {
  const TodaysVisit({Key? key}) : super(key: key);

  @override
  State<TodaysVisit> createState() => _TodaysVisitState();
}

class _TodaysVisitState extends State<TodaysVisit> {
  DateTime _dateTime = DateTime.now();
  bool checkedValue = false;
  bool checkedValue1 = false;
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
        backgroundColor: bgGray,
        appBar: AppBar(
          backgroundColor: colorPrimary,
          titleSpacing: 0,
          elevation: 1,
          centerTitle: false,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),
          title: const Text(
            Strings.todaysVisit,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold),
          ),
          actions: [
            InkWell(
              onTap: () {
                Get.to(NotificationsListing());
              },
              child: Container(
                margin: const EdgeInsets.only(right: 15),
                child: Image.asset(
                  'lib/Assets/Images/bell.png',
                  width: 25,
                  height: 25,
                ),
              ),
            )
          ],
        ),
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Color(0xffD9D9D9),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: Colors.grey.shade400,
                      )),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: TextField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Today’s Date",
                          hintStyle: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 14,
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin:
                      EdgeInsets.only(left: 35, right: 10, top: 0, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        width: 95,
                        height: 30,
                        child: Row(children: [
                          Text(
                            "Single",
                            style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              fontSize: 14,
                            ),
                          ),
                          Checkbox(
                              value: checkedValue,
                              onChanged: ((value) {
                                setState(() {
                                  checkedValue = !checkedValue;
                                });
                              }))
                        ]),
                      ),
                      Container(
                        width: 85,
                        height: 30,
                        child: Row(children: [
                          Text(
                            "Joint",
                            style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              fontSize: 14,
                            ),
                          ),
                          Checkbox(
                              value: checkedValue1,
                              onChanged: ((value) {
                                setState(() {
                                  checkedValue1 = !checkedValue1;
                                });
                              }))
                        ]),
                      ),
                      Container(
                        width: 135,
                        height: 45,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: Colors.grey.shade400,
                            )),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: TextField(
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "With Whom",
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade900,
                                  fontFamily: "Poppins-Regular",
                                  fontSize: 14,
                                )),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 45,
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Color(0xffD9D9D9),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: Colors.grey.shade400,
                      )),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: TextField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Route",
                          hintStyle: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 14,
                          )),
                    ),
                  ),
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
                      textStyle: TextStyle(
                          color: colorPrimary.withOpacity(0.7),
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.bold),
                    ),
                    items: [
                      "Grain N Grace",
                      "Grain N Grace1",
                      "Grain N Grace 3"
                    ],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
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
                    selectedItem: "Primary Customer",
                  ),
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
                      textStyle: TextStyle(
                          color: colorPrimary.withOpacity(0.7),
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.bold),
                    ),
                    items: [
                      "Grain N Grace",
                      "Grain N Grace1",
                      "Grain N Grace 3"
                    ],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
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
                    selectedItem: "Secondary customer",
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 45,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: Colors.grey.shade300)),
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: TextField(
                      decoration: InputDecoration(
                          hintStyle: TextStyle(
                              color: Colors.grey.shade800, fontSize: 14),
                          hintText: "Start Time",
                          border: InputBorder.none,
                          suffixIcon: InkWell(
                            onTap: () {},
                            child: ImageIcon(
                              AssetImage(
                                "lib/Assets/Images/clock.png",
                              ),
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
                  width: MediaQuery.of(context).size.width,
                  height: 45,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: Colors.grey.shade300)),
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: TextField(
                      decoration: InputDecoration(
                          hintText: "End Time",
                          hintStyle: TextStyle(
                              color: Colors.grey.shade800, fontSize: 14),
                          border: InputBorder.none,
                          suffixIcon: InkWell(
                            onTap: (() {}),
                            child: ImageIcon(
                              AssetImage(
                                "lib/Assets/Images/clock.png",
                              ),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                          onTap: (() {}),
                          overlayColor: MaterialStateProperty.all(Colors.grey),
                          child: Container(
                            width: 175,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: Color(0xff554625),
                            ),
                            child: Center(
                                child: Text(
                              "ADD NEW VISIT",
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            )),
                          ))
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
                      InkWell(
                        onTap: () {},
                        overlayColor: MaterialStateProperty.all(Colors.grey),
                        child: Container(
                          width: 175,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border:
                                Border.all(color: Color(0xff554625), width: 2),
                          ),
                          child: Center(
                            child: Text(
                              "CANCEL",
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  color: Color(0xff554625),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                          onTap: (() {}),
                          overlayColor: MaterialStateProperty.all(Colors.grey),
                          child: Container(
                            width: 175,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: Color(0xff554625),
                            ),
                            child: Center(
                                child: Text(
                              "SUBMIT",
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            )),
                          ))
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
