// ignore_for_file: prefer_const_constructors

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/AttendanceController.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/LeaveApplication.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class DailyAttendance extends StatefulWidget {
  @override
  State<DailyAttendance> createState() => _DailyAttendanceState();
}

class _DailyAttendanceState extends State<DailyAttendance> {
  AttendanceController controller = Get.put(AttendanceController());

  bool buttontext = false;
  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      controller.today = day;
    });
  }

  var attendance;
  @override
  void initState() {
    Attendance();
    super.initState();
  }

  Attendance() async {
    attendance = await getSavedObject('attendance');
    print(attendance.toString());
  }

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
                Strings.dailyAttendance,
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
            body: Form(
              key: formKey,
              child: GetBuilder<AttendanceController>(
                  init: AttendanceController(),
                  initState: (_) {},
                  builder: (controller) {
                    return Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SingleChildScrollView(
                            child: Column(children: [
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 25),
                            width: MediaQuery.of(context).size.width,
                            height: 365,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: TableCalendar(
                                rowHeight: 40,
                                availableGestures: AvailableGestures.all,
                                calendarFormat: CalendarFormat.month,
                                startingDayOfWeek: StartingDayOfWeek.monday,
                                daysOfWeekHeight: 40,
                                daysOfWeekStyle: DaysOfWeekStyle(
                                    weekendStyle: TextStyle(
                                        fontFamily: "Poppins-Regular"),
                                    weekdayStyle: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                    )),
                                calendarStyle: CalendarStyle(
                                    selectedDecoration: BoxDecoration(
                                        color: Color(0xffAD8D14),
                                        shape: BoxShape.circle),
                                    markerDecoration: BoxDecoration(
                                        color: Color(0xffAD8D14))),
                                locale: "en_US",
                                headerStyle: HeaderStyle(
                                    headerMargin: EdgeInsets.only(
                                        left: 40,
                                        top: 10,
                                        right: 40,
                                        bottom: 10),
                                    formatButtonVisible: false,
                                    titleCentered: true),
                                focusedDay: controller.today,
                                firstDay: DateTime.utc(2015, 10, 16),
                                lastDay: DateTime.utc(2030, 3, 14),
                                onDaySelected: _onDaySelected,
                                selectedDayPredicate: (day) =>
                                    isSameDay(day, controller.today),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                                Text(
                                  "Mark Attendance",
                                  style: TextStyle(
                                      fontFamily: 'Poppins-Regular',
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${DateFormat('dd MMM yyyy').format(controller.today)}",
                                  style: TextStyle(
                                    fontFamily: 'Poppins-Regular',
                                    fontSize: 12,
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Working Time",
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontFamily: "Poppins-Regular",
                                      fontWeight: FontWeight.bold),
                                ),
                                Row(
                                  children: [
                                    Checkbox(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      checkColor: Colors.black,
                                      side: BorderSide(
                                          color: Color(0xff554625), width: 2),
                                      value: controller.checkbox1,
                                      onChanged: (value) {
                                        //value may be true or false
                                        setState(() {
                                          controller.checkbox1 =
                                              controller.checkbox1;
                                          controller.second_half = 1;
                                          print(controller.second_half);
                                        });
                                      },
                                    ),
                                    Text(
                                      "First half",
                                      style: TextStyle(
                                          fontFamily: "'Poppins-Regular",
                                          color: Colors.grey.shade800),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Checkbox(
                                      checkColor: Colors.black,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      side: BorderSide(
                                          color: Color(0xff554625), width: 2),
                                      value: controller.checkbox11,
                                      onChanged: (value) {
                                        //value may be true or false
                                        setState(() {
                                          controller.checkbox11 =
                                              !controller.checkbox11;
                                          controller.second_half = 1;
                                        });
                                      },
                                    ),
                                    Text(
                                      "Second half",
                                      style: TextStyle(
                                          fontFamily: "'Poppins-Regular",
                                          color: Colors.grey.shade800),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: TextFormField(
                                controller: controller.commentcontroller,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 10.0, horizontal: 10.0),
                                  fillColor: Colors.white,
                                  filled: true,
                                  hintText: "Comments",
                                  hintStyle: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      fontSize: 13),
                                  border: InputBorder.none,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(75),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      )),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(75),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      )),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please enter Comment";
                                  }
                                  return null;
                                }),
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          InkWell(
                              onTap: () async {
                                if (formKey.currentState!.validate()) {
                                  await controller.Addattendance();
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 30),
                                height: 40,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                    color: Color(0xff554625),
                                    borderRadius: BorderRadius.circular(20)),
                                child: Center(
                                    child: attendance.toString() == "null"
                                        ? Text(
                                            "START DAY",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                          )
                                        : Text(
                                            "END DAY",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                          )),
                              ))
                          // : InkWell(
                          //     onTap: () async {
                          //       if (formKey.currentState!.validate()) {
                          //         await controller.Addattendance();
                          //       }
                          //     },
                          //     child: Container(
                          //       margin:
                          //           EdgeInsets.symmetric(horizontal: 30),
                          //       height: 40,
                          //       width: MediaQuery.of(context).size.width,
                          //       decoration: BoxDecoration(
                          //           color: Color(0xff554625),
                          //           borderRadius:
                          //               BorderRadius.circular(20)),
                          //       child: Center(
                          //         child: Text(
                          //           "END DAY"

                          //           ,
                          //           style: TextStyle(
                          //               fontFamily: "Poppins-Regular",
                          //               fontSize: 14,
                          //               color: Colors.white,
                          //               fontWeight: FontWeight.bold),
                          //         ),
                          //       ),
                          //     ))
                        ])));
                  }),
            )));
  }
}
