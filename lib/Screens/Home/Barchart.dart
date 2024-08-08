import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Resource/colors.dart';

class BarChartItems extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: HomePage(),
    );
  }
}

class DataItem {
  int x;
  double y1;
  double y2;
  double y3;
  DataItem(
      {required this.x, required this.y1, required this.y2, required this.y3});
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.put(HomeController());
    return Scaffold(
        body: Obx(
      () => homeController.isLoading.value
          ? Center(
              child: CircularProgressIndicator(
                color: colorPrimary,
              ),
            )
          : BarChart(BarChartData(
              titlesData: FlTitlesData(show: false),
              gridData: FlGridData(show: false),
              borderData: FlBorderData(
                show: false,
              ),
              groupsSpace: 1,
              barGroups: [
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 13,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 12.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 11,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 12,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 11,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 10.5,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 11.5,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 9,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 12,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 11,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 10,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 9.2,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 3, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 9,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 4, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 8.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 5, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 6, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 7.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 7, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 6.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 5.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 7.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 6.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 5.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 4,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 3,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 2.8,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(
                        borderRadius: BorderRadius.circular(1),
                        fromY: 0,
                        toY: 3.1,
                        width: 12,
                        color: Color(0xffAF7900).withOpacity(.3)),
                  ]),
                ])),
    ));
  }
}
