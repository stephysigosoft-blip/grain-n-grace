import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:pie_chart/pie_chart.dart';

class PieCharts extends StatelessWidget {
  HomeController homeController=Get.put(HomeController());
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
    return Obx(
            () => homeController.loading.value
                ? Center(
                    child: CircularProgressIndicator(
                      color: colorPrimary,
                    ),
                  )
                : Scaffold(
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
    )
    );
  }
}
