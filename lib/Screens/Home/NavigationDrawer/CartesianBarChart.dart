import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Model/CollectionChartModel.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


class CartesianBarChart extends StatefulWidget {
  const CartesianBarChart({Key? key}) : super(key: key);

  @override
  State<CartesianBarChart> createState() => _CartesianBarChartState();
}

class _CartesianBarChartState extends State<CartesianBarChart> {
  HomeController homeController = Get.put(HomeController());
  final List<ChartData> chartData = [
    ChartData(1, 35),
    ChartData(2, 23),
    ChartData(3, 34),
    ChartData(4, 25),
    ChartData(5, 40)
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        builder: (homeController) =>
        homeController.collectionChartList.length>0 ?
        Container(
            width: MediaQuery
                .of(context)
                .size
                .width,
            height: 90,
            child: SfCartesianChart(
                primaryXAxis: CategoryAxis(
                    majorGridLines: const MajorGridLines(width: 0)
                ),
                series: <CartesianSeries>[
                  // Initialize line series
                  ColumnSeries<Collection, String>(
                      dataSource: homeController.collectionChartList,
                      xValueMapper: (Collection data, _) => data.month,
                      yValueMapper: (Collection data, _) => data.paidAmount,
                      pointColorMapper: (Collection sales, _) => Color(0xffAF7900).withOpacity(.3)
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
  final double? x;
  final double? y;
}
