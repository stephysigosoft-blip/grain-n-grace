import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';

import '../../Model/LIneChartModel.dart';
import '../../Resource/colors.dart';

class LineGraph extends StatelessWidget {
  const LineGraph({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeController homeController= Get.put(HomeController());

    // Message minValue = homeController.lineChartList[0].message.reduce((a, b) => a.grandTotal < b.grandTotal ? a : b);
    // Message maxValue = homeController.lineChartList[0].message.reduce((a, b) => a.grandTotal >b.grandTotal ? a : b);

    return Obx(
            () => homeController.dataloading.value
                ? Center(
                    child: CircularProgressIndicator(
                      color: colorPrimary,
                    ),
                  )
                :Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        width: MediaQuery.of(context).size.width,
        height: 90,
        child: LineChart(
            LineChartData(
          titlesData: FlTitlesData(
            show: false,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(
                getTitlesWidget: (value, meta) => Container(),
                showTitles: true,
                reservedSize: 10,
              ),
            ),
          ),
          gridData: FlGridData(show: false),
          borderData: FlBorderData(
              show: false,
              border: Border.all(color: const Color(0xffAF7900), width: 1)),
          minX: -0.00,
          maxX: 12.5,
          minY: -1,
          maxY: 6,

          lineBarsData: [
            // LineChartBarData(
            //   spots: homeController.flspots,
            //   // [
            //
            //     // FlSpot(0, 1),
            //     // FlSpot(1.1, 2.2),
            //     // FlSpot(2.2, 3),
            //     // FlSpot(4, 4),
            //     // FlSpot(5, 5),
            //     // FlSpot(6, 6),
            //     // FlSpot(7, 3),
            //     // FlSpot(8, 4),
            //     // FlSpot(9, 2),
            //     // FlSpot(10, 4),
            //     // FlSpot(11, 5),
            //     // FlSpot(12.5, 2)
            //   // ],
            //   isCurved: true,
            //   color: colorPrimary,
            //   barWidth: -1,
            //   isStrokeCapRound: false,
            //   dotData: FlDotData(
            //     getDotPainter: (p0, p1, p2, p3) => FlDotCirclePainter(
            //         strokeWidth: -20,
            //         strokeColor: Color(0xffAF7900).withOpacity(.2),
            //         color: Color(0xffAF7900).withOpacity(.7)),
            //     show: true,
            //   ),
            //   belowBarData: BarAreaData(
            //     color: Color(0xffAF7900).withOpacity(.2),
            //     show: true,
            //   ),
            // ),
          ],
        ))));
  }
}
