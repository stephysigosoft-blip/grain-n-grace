import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Attendance/MonthlyAttendance.dart';
import 'package:grain_n_grace/Screens/Order/PrimaryOrderLists.dart';
import 'package:grain_n_grace/Screens/Order/SecondaryOrderLists.dart';

import '../../../Resource/Strings.dart';
import '../../Budget/BudgetVersusActual.dart';
import '../../ChefPerfomance/ChefPerformance.dart';
import '../../Customer/CustomerLists.dart';
import '../../DailySales/DailySales.dart';
import '../../Expense/Expense.dart';
import '../../Forecast/ItemWiseForecast.dart';
import '../../Leave/Leave.dart';
import '../../TodaysVisit/TodaysVisit.dart';
import '../../TodaysVisit/TodaysVisitView.dart';

class ReportsItems extends StatelessWidget {
  const ReportsItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.to(const PrimaryOrderLists());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.primaryoredrlist,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const SecondaryOrderLists());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.secondaryorderlist,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const DailySales());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.dailySales,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const MonthlyAttendance());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.monthlyattendance,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const Leave());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.leaves,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const CustomerLists());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.customerlist,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const BudgetVersusActual());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.budgetvsactual,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const ItemWiseForecast());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.itemwiseforcast,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const Expense());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.expense,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ChefPerformance());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.chefperfomence,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const TodaysVisitView());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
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
          height: 10,
        ),
      ],
    );
  }
}
