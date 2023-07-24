import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Model/LIneChartModel.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CartesianChart extends StatefulWidget {
  const CartesianChart({Key? key}) : super(key: key);

  @override
  State<CartesianChart> createState() => _CartesianChartState();
}

class _CartesianChartState extends State<CartesianChart> {
  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.put(HomeController());
    return Scaffold(
      body: Center(
        child: SfCartesianChart(
            primaryXAxis: CategoryAxis(),
            series: <ChartSeries>[
              // Initialize line series
              LineSeries<LineChartModel, String>(
                  enableTooltip: true,
                  dataSource: homeController.lineChartList,
                    // Bind data source
                    // ChartData('Jan', 35),
                    // ChartData('Feb', 28),
                    // ChartData('Mar', 34),
                    // ChartData('Apr', 32),
                    // ChartData('May', 40)
                  // ],
                  xValueMapper: (LineChartModel data, _) => data.message[0].month,
                  yValueMapper: (LineChartModel data, _) => data.message[0].grandTotal
              )
            ]
        )
        ),
    );

  }
}
class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double? y;
}
