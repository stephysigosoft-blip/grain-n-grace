import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pie_chart/pie_chart.dart';

import 'package:grain_n_grace/Controllers/HomeController.dart';

class PieCharts extends StatelessWidget {
  HomeController homeController = Get.put(HomeController());
  Map<String, double> dataMap = {
    "ECUST0002": 2,
    "ECUST0018": 1,
    "ECUST0020": 8,
    "ECUST0019": 3,
  };
  final colorList = <Color>[
    Color(0xff000000),
    Color(0xff332A16),
    Color(0xff554625),
    Color(0xff73664A)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: GetBuilder<HomeController>(
            builder: (homeController) =>
                homeController.outletChartList.isNotEmpty
                    ? PieChart(
                        chartType: ChartType.disc,
                        colorList: colorList,
                        dataMap: homeController.outletChartList,
                        chartRadius: MediaQuery.of(context).size.width / 1.1,
                        legendOptions: LegendOptions(
                            legendPosition: LegendPosition.right,
                            legendShape: BoxShape.circle,
                            legendTextStyle: TextStyle(
                              fontFamily: "Poppins-Regular",
                            )),
                        chartValuesOptions: ChartValuesOptions(
                          showChartValues: false,
                          showChartValuesInPercentage: false,
                        ),
                      )
                    : Container(
                        child: Center(
                        child: Text(
                          "Nothing to show",
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ))));
  }
}
