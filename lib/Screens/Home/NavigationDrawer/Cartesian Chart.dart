import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Model/LIneChartModel.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CartesianChart extends StatefulWidget {
  const CartesianChart({Key? key}) : super(key: key);

  @override
  State<CartesianChart> createState() => _CartesianChartState();
}

class _CartesianChartState extends State<CartesianChart> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        builder: (homeController) => homeController.salesChartList.isNotEmpty
            ? Container(
                width: MediaQuery.of(context).size.width,
                height: 145,
                child: SfCartesianChart(
                    primaryXAxis: CategoryAxis(),
                    series: <CartesianSeries<Message, String>>[
                      LineSeries<Message, String>(
                          dataSource: homeController.salesChartList,
                          color: colorPrimary,
                          markerSettings: MarkerSettings(
                            color: colorPrimary,
                            isVisible: true,
                            shape: DataMarkerType.circle,
                            width: 3,
                            height: 3,
                          ),
                          xValueMapper: (Message data, _) => data.month,
                          yValueMapper: (Message data, _) => data.grandTotal)
                    ]))
            : Container(
                height: 130,
                child: Center(
                  child: Text(
                    "Nothing to show",
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                )));
  }
}

class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double? y;
}
