// ignore_for_file: prefer_const_constructors

import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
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
@override
  void initState() {
    controller.employeecodefetching();
    super.initState();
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
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 8),
                              child: Row(
                                children: [
                                  Text(
                                    "Working Time",
                                    style: TextStyle(
                                        fontSize: 11,
                                        fontFamily: "Poppins-Regular",
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Checkbox(
                                    checkColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    side: BorderSide(color: Color(0xff554625)),
                                    value: controller.firstHalf,
                                    onChanged: (value) {
                                      //value may be true or false
                          
                                      if (controller.secondHalf) {
                                        controller.secondHalf = false;
                                      }
                                      controller.firstHalf = value!;
                                      controller.update();
                                    },
                                  ),
                                  Text(
                                    "First half",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: "'Poppins-Regular",
                                        color: Colors.grey.shade800),
                                  ),
                                  Checkbox(
                                    checkColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    side: BorderSide(color: Color(0xff554625)),
                                    value: controller.secondHalf,
                                    onChanged: (value) {
                                      //value may be true or false
                          
                                      if (controller.firstHalf) {
                                        controller.firstHalf = false;
                                      }
                                      controller.secondHalf = value!;
                                      controller.update();
                                    },
                                  ),
                                  Text(
                                    "Second half",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: "'Poppins-Regular",
                                        color: Colors.grey.shade800),
                                  ),
                                  Checkbox(
                                    checkColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    side: BorderSide(color: Color(0xff554625)),
                                    value: controller.halfDayCheck,
                                    onChanged: (value) {
                                      //value may be true or false
                          
                                      // if (controller.firstHalf ||
                                      //     controller.secondHalf) {
                                      //   controller.firstHalf = false;
                                      //   controller.secondHalf = false;
                                      // }
                                      controller.halfDayCheck = value!;
                                      controller.update();
                                    },
                                  ),
                                  Text(
                                    "Half day",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: "'Poppins-Regular",
                                        color: Colors.grey.shade800),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          //  Padding(
                          //    padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 10),
                          //    child: DropdownSearch<employeeData>(
                          //             popupProps: PopupProps.menu(
                          //               showSelectedItems: false,
                          //               showSearchBox: true,
                          //               itemBuilder: (_, item, isSelected) =>
                          //                   Padding(
                          //                 padding: const EdgeInsets.symmetric(
                          //                     vertical: 10, horizontal: 5),
                          //                 child: Text(
                          //                   "${item.Name}(${item.Code})",
                          //                   style: TextStyle(fontSize: 15),
                          //                 ),
                          //               ),
                          //             ),
                          //             dropdownBuilder: (_, item) {
                          //               return item == null
                          //                   ? Text(
                          //                       "Employee",
                          //                       style: TextStyle(fontSize: 14),
                          //                     )
                          //                   : controller.employee.isEmpty
                          //                       ? Text(
                          //                           "Employee",
                          //                           style:
                          //                               TextStyle(fontSize: 14),
                          //                         )
                          //                       : Text(
                          //                           controller.employee,
                          //                           style:
                          //                               TextStyle(fontSize: 14),
                          //                         );
                          //             },
                          //             itemAsString: (item) =>
                          //                 "${item.Name}(${item.Code})",
                          //             items: controller.employeelist,
                          //             dropdownDecoratorProps:
                          //                 DropDownDecoratorProps(
                          //               dropdownSearchDecoration: InputDecoration(
                          //                   fillColor: Colors.white,
                          //                   filled: true,
                          //                   border: OutlineInputBorder(
                          //                       borderRadius: const BorderRadius.all(
                          //                           Radius.circular(80)),
                          //                       borderSide: BorderSide(
                          //                           color:
                          //                               Colors.grey.shade300)),
                          //                   focusedBorder: OutlineInputBorder(
                          //                       borderRadius: const BorderRadius.all(
                          //                           Radius.circular(80)),
                          //                       borderSide: BorderSide(
                          //                           color:
                          //                               Colors.grey.shade300)),
                          //                   errorBorder: OutlineInputBorder(
                          //                       borderRadius:
                          //                           const BorderRadius.all(
                          //                               Radius.circular(80)),
                          //                       borderSide: BorderSide(color: Colors.grey.shade300)),
                          //                   focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                          //                   enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                          //                   hintText: Strings.secondarycustomers,
                          //                   floatingLabelBehavior: FloatingLabelBehavior.never,
                          //                   hintStyle: TextStyle(fontSize: 13.0, fontFamily: "Poppins-Regular"),
                          //                   contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                          //             ),
                          //             onChanged: (employeeData? value) {
                          //               controller.employeecode=value!.Code;
                          //               controller.employee=value.Name;
                          //             },
                          //             autoValidateMode:
                          //                 AutovalidateMode.onUserInteraction,
                          //             validator: (value) {
                          //               if (value == null) {
                          //                 return "Select employee";
                          //               }
                          //               return null;
                          //             },
                          //    ),
                          //  ),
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
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () async {
                                if (controller.halfDayCheck) {
                                  if (controller.firstHalf ||
                                      controller.secondHalf) {
                                    if (formKey.currentState!.validate()) {
                                      await controller.addattendance();
                                    }
                                  } else {
                                    showToast(
                                        "Please choose either firsthalf or secondhalf");
                                  }
                                } else {
                                  if (controller.firstHalf ||
                                      controller.secondHalf) {
                                    var attendance =
                                        await getSavedObject('attendance');
                                    if (attendance.toString() == "null") {
                                      if (formKey.currentState!.validate()) {
                                        await controller.addattendance();
                                      }
                                    } else if (attendance.toString() ==
                                            "firsthalf" &&
                                        !controller.secondHalf) {
                                      showToast("Please select second half ");
                                    } else {
                                      if (formKey.currentState!.validate()) {
                                        await controller.addattendance();
                                        removename('attendance');
                                      }
                                    }
                                  } else {
                                    showToast("Choose working time");
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xff554625),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                minimumSize: Size(
                                  MediaQuery.of(context).size.width,
                                  40,
                                ),
                              ),
                              child: Center(
                                  child: Text(
                                controller.button.text,
                                style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              )),
                            ),
                          )
                        ])));
                  }),
            )));
  }
}
