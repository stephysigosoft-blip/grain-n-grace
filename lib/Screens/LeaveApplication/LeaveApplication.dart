import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/DetailsPage.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class LeaveApplication extends StatefulWidget {
  const LeaveApplication({Key? key}) : super(key: key);

  @override
  State<LeaveApplication> createState() => _LeaveApplicationState();
}

class _LeaveApplicationState extends State<LeaveApplication> {
  bool checkbox1 = false;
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
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              ),
            ),
            title: Text(
              Strings.liveApplication,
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
          body: GetBuilder<LeaveController>(
              init: LeaveController(),
              initState: (_) {},
              builder: (controller) {
                return Obx(
                  () => controller.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: colorPrimary,
                          ),
                        )
                      : Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  height: 90,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Employee Code: 12345",
                                          style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                              color: Colors.grey.shade900),
                                        ),
                                        Text(
                                          "Employee Name",
                                          style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: Colors.grey.shade900),
                                        ),
                                        Text(
                                          "Department name",
                                          style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                              color: Colors.grey.shade900),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 65,
                                  margin: EdgeInsets.only(
                                      top: 2.h, left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<String>(
                                      popupProps: PopupProps.menu(
                                        showSelectedItems: true,
                                        showSearchBox: true,
                                        // textStyle: TextStyle(
                                        //     color: colorPrimary.withOpacity(0.5),
                                        //     fontSize: 12,
                                        //     fontFamily: 'Poppins-Regular',
                                        //     fontWeight: FontWeight.bold),
                                      ),
                                      items: controller.leavetypelist,
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                          border: InputBorder.none,
                                          label: Text(
                                            'Leave type',
                                            style: TextStyle(
                                                color: colorPrimary
                                                    .withOpacity(0.5),
                                                fontSize: 12,
                                                fontFamily: 'Poppins-Regular',
                                                fontWeight: FontWeight.bold),
                                          ),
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
                                      onChanged: (Value) {
                                        controller.leavetype = Value!;
                                      },
                                      selectedItem: controller.leavetype.isEmpty
                                          ? null
                                          : controller.leavetype),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  height: 50,
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: TextField(
                                        decoration: InputDecoration(
                                      hintText: "8",
                                      hintStyle: TextStyle(
                                          fontFamily: "Poppins.Regular",
                                          color: Colors.grey.shade500,
                                          fontSize: 13),
                                      labelText: "Leave Balance",
                                      labelStyle: TextStyle(
                                          fontFamily: "Poppins.Regular",
                                          color: Colors.grey.shade500,
                                          fontSize: 13),
                                      border: InputBorder.none,
                                    )),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  height: 50,
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: TextField(
                                        controller: controller.dateinput,
                                        decoration: InputDecoration(
                                          hintText: "From Date",
                                          hintStyle: TextStyle(
                                              fontFamily: "Poppins-Ragular",
                                              fontSize: 14),
                                          suffixIcon: InkWell(
                                            onTap: () async {
                                              DateTime? pickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                initialDate: DateTime.now(),
                                                firstDate: DateTime.now(),
                                                lastDate: DateTime.now()
                                                    .add(Duration(days: 356)),
                                              );
                                              if (pickedDate != null) {
                                                String formattedDate =
                                                    DateFormat('yyyy-MM-dd')
                                                        .format(pickedDate);
                                                setState(() {
                                                  controller.dateinput.text =
                                                      formattedDate; //set output date to TextField value.
                                                });
                                              } else {
                                                print("Date is not selected");
                                              }
                                            },
                                            child: Icon(
                                              Icons.calendar_today_outlined,
                                              color: Colors.grey.shade800,
                                            ),
                                          ),
                                          border: InputBorder.none,
                                        )),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  height: 50,
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: TextField(
                                        controller: controller.dateinput1,
                                        decoration: InputDecoration(
                                          hintText: "To Date",
                                          hintStyle: TextStyle(
                                              fontFamily: "Poppins-Ragular",
                                              fontSize: 14),
                                          suffixIcon: InkWell(
                                            onTap: () async {
                                              DateTime? pickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                initialDate: DateTime.now(),
                                                firstDate: DateTime.now(),
                                                lastDate: DateTime.now()
                                                    .add(Duration(days: 356)),
                                              );
                                              if (pickedDate != null) {
                                                String formattedDate =
                                                    DateFormat('yyyy-MM-dd')
                                                        .format(pickedDate);
                                                setState(() {
                                                  controller.dateinput1.text =
                                                      formattedDate; //set output date to TextField value.
                                                });
                                              } else {
                                                print("Date is not selected");
                                              }
                                            },
                                            child: Icon(
                                              Icons.calendar_today_outlined,
                                              color: Colors.grey.shade800,
                                            ),
                                          ),
                                          border: InputBorder.none,
                                        )),
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      activeColor: Colors.amber,
                                      value: checkbox1,
                                      onChanged: (value) {
                                        //value may be true or false
                                        setState(() {
                                          checkbox1 = !checkbox1;
                                        });
                                      },
                                    ),
                                    Text(
                                      "Half day",
                                      style: TextStyle(
                                          fontFamily: "Poppins-Regular",
                                          fontSize: 14),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  height: 50,
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: TextField(
                                        controller: controller.leavereason,
                                        decoration: InputDecoration(
                                          hintText: "Leave Reason",
                                          hintStyle: TextStyle(
                                              fontFamily: "Poppins.Regular",
                                              color: Colors.grey.shade600,
                                              fontSize: 14),
                                          border: InputBorder.none,
                                        )),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                DeatailsPage(),
                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 30),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {},
                                        child: Container(
                                          height: 40,
                                          width: 160,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              border: Border.all(
                                                width: 2,
                                                color: colorPrimary,
                                              )),
                                          child: Center(
                                            child: Text(
                                              "CANCEL",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: colorPrimary,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          controller.LeaveApplication();
                                        },
                                        child: Container(
                                          height: 40,
                                          width: 160,
                                          decoration: BoxDecoration(
                                              color: colorPrimary,
                                              borderRadius:
                                                  BorderRadius.circular(100)),
                                          child: Center(
                                            child: Text(
                                              "SUBMIT",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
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
                );
              })),
    );
  }
}
