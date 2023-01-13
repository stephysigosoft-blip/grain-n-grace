import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class PieCharts extends StatelessWidget {
  Map<String, double> dataMap = {
    "Mauris Pulvinar": 2,
    "Suspendisse": 1,
    "Duis auctor era": 8,
    "Cras faucibus": 3,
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
      body: PieChart(
        chartType: ChartType.disc,
        colorList: colorList,
        dataMap: dataMap,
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
      ),
    );
  }
}
