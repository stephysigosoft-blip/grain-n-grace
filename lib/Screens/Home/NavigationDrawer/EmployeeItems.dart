import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/SalarySlip/SalarySlip.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/ViewRoutePlan.dart';

import '../../../Resource/Strings.dart';
import '../../Attendance/DailyAttendance.dart';
import '../../LeaveApplication/LeaveApplication.dart';
import '../../TodaysVisit/TodaysVisit.dart';
import '../../ViewLeaveApplication/ViewLeaveApplication.dart';

class EmployeeItems extends StatelessWidget {
  const EmployeeItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.to(DailyAttendance());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.dailyAttendance,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(LeaveApplication());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.addnewleaveapplication,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(ViewLeaveApplication());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewleaveapplication,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
             Get.to(() => ViewRRoutePlan());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewRoutPlan,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.to(TodaysVisit());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.todaysVisit,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.back();
            Get.to(Salaryslip());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "Salary slip",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
