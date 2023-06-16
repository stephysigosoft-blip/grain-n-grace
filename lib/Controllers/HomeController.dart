import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/CollectionChartModel.dart';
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
  CollectionchartModel? collectionchart;
  RxBool isLoading = false.obs;

  List<String> customerName = [];

  @override
  void onInit() {
    getSavedObject('fullName').then((value) => userName.value = value);
    assignName();
    update();
    super.onInit();
  }

  assignName() async {
    await Get.put(HelperContrller()).getCustomerName().then((value) {
      print(value);
      customerName.addAll(value);
      print(customerName[0]);
    });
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
      print(response.data);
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
}
