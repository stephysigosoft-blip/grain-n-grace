import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/CollectionChartModel.dart';
import 'package:grain_n_grace/Model/LIneChartModel.dart';
import 'package:grain_n_grace/Model/PieChartModel.dart';
import 'package:grain_n_grace/Model/ViewSalesOrderModel.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/Cartesian%20Chart.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/InternetAvailability.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class HomeController extends GetxController {
  RxString userName = "".obs;
  CollectionchartModel? collectionchart;
  PiechartModel? piechartmodel;
  LineChartModel? lineChartModel;
  RxBool isLoading = false.obs;
  RxBool loading = false.obs;
  RxBool dataloading = false.obs;
  RxBool mainloading = false.obs;

  List<String> customerName = [];
  List<LineChartModel> lineChartList = <LineChartModel>[];
  // List<FlSpot>flspots = [];

  @override
  void onInit() {
    getSavedObject('fullName').then((value) => userName.value = value);
    assignName();
    update();
    super.onInit();
  }

  assignName() async {
    mainloading(true);
    await Get.put(HelperContrller()).getCustomerName().then((value) {
      customerName.addAll(value);
      // customerName.insert(0, "All Distributors");
    });
    mainloading(false);
    update();
  }

  collectionChart(
      String distributors, String modeofpayment, String year) async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.collectionchart;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_name": "$distributors","mode_of_payment":"$modeofpayment","year":"$year"}'
      };
      var bodys = {'fields': '{"["*"]"}'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: distributors == "All Distributors" ? bodys : body);
      if (response.statusCode == 200) {
        CollectionchartModel data =
            CollectionchartModel.fromJson(response.data);
        print(response.data);
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  pieChart(String distributoroutlet, String monthoutlet) async {
    try {
      loading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.piechart;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer":"$distributoroutlet","year":"$monthoutlet"}'
      };
      var bodys = {'fields': '{"["*"]"}'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters:
              distributoroutlet == "All Distributors" ? bodys : body);
      if (response.statusCode == 200) {
        PiechartModel data = PiechartModel.fromJson(response.data);
        print(response.data);
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      loading(false);
    }
    return null;
  }

  lineChart(String distributorsales, String year) async {
    print("Base URL : " + ApiConfigs.BASE_URL + ApiEndPoints.linechart);
    try {
      dataloading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.linechart;
      Dio dio = Dio();
      var body = {
         'filters': '{"customer":"$distributorsales","year":"$year"}'
      };
      var bodys = {'fields': '{"["*"]"}'};
      print("Body : " + body.toString());
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: body);
      if (response.statusCode == 200) {
        LineChartModel data = LineChartModel.fromJson(response.data);
        lineChartList.clear();
        lineChartList.add(data);
        // for(int i=0;i<lineChartList.length;i++){
        //   // double x_value = i+1;
        //   // double y_value = lineChartList[0].message[i].grandTotal/10000;
        //   // flspots.add(FlSpot(x_value,y_value));
        //
        // }
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      dataloading(false);
    }
    return null;
  }
}
