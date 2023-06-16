import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/CollectionChartModel.dart';
import 'package:grain_n_grace/Model/LIneChartModel.dart';
import 'package:grain_n_grace/Model/PieChartModel.dart';
import 'package:grain_n_grace/Model/ViewSalesOrderModel.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/InternetAvailability.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class HomeController extends GetxController {
  RxString userName = "".obs;
  String payment = "";
  String distributors = "";
  String distributoroutlet = "";
  String distributorsales = "";
  String month = "";
  String monthoutlet = "";
  String salesmonth="";

  CollectionchartModel? collectionchart;
  PiechartModel? piechartmodel;
  LineChartModel? lineChartModel;
  RxBool isLoading = false.obs;
  RxBool loading = false.obs;
  RxBool dataloading = false.obs;
  RxBool mainloading = false.obs;

  


  List<String> customerName = [];

  @override
  void onInit() {
    getSavedObject('fullName').then((value) => userName.value = value);
    assignName();
    update();
    super.onInit();
    pieChart();
    lineChart();
  }

  assignName() async {
    mainloading(true);
    await Get.put(HelperContrller()).getCustomerName().then((value) {
      print(value);
      customerName.addAll(value);
      print(customerName[0]);
    });
    mainloading(false);
    update();
  }

  collectionChart() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.collectionchart;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_name": "$distributors","mode_of_payment":"$payment","month":"$month"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        CollectionchartModel data =
            CollectionchartModel.fromJson(response.data);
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

  pieChart() async {
    try {
      loading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.piechart;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer":"$distributoroutlet","month":"$monthoutlet"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        PiechartModel data = PiechartModel.fromJson(response.data);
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

  lineChart() async {
    try {
      dataloading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.linechart;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer_name":"$distributorsales","month":"$salesmonth"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        LineChartModel data = LineChartModel.fromJson(response.data);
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
      dataloading(false);
    }
    return null;
  }
}
