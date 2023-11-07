import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Model/LIneChartModel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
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
    showToast(homeController.salesChartList.length.toString());
    return
      GetBuilder<HomeController>(
          builder: (homeController) =>
          homeController.salesChartList.length>0 ?
              Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  height: 90,
                  child: SfCartesianChart(
                      primaryXAxis: CategoryAxis(),
                      series: <ChartSeries>[
                        // Initialize line series
                        LineSeries<Message, String>(
                            dataSource: homeController.salesChartList,
                            /*dataSource: [
                    // Bind data source
                    ChartData('Jan', 35),
                    ChartData('Feb', 28),
                    ChartData('Mar', 34),
                    ChartData('Apr', 32),
                    ChartData('May', 40)
                   ],*/
                            xValueMapper: (Message data, _) => data.month,
                            yValueMapper: (Message data, _) => data.grandTotal
                          /* xValueMapper: (ChartData data, _) => data.x,
                  yValueMapper: (ChartData data, _) => data.y*/
                        )
                      ]
                  )
              ) :
          Container(
              child: Center(
                child: Text("Nothing to show",
                  style: TextStyle(color: Colors.black,
                      fontWeight: FontWeight.bold),),
              )
          )
      );
  }

  }
class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double? y;
}
