import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/FileModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';


class BrochureController extends GetxController {
  RxBool isLoading = false.obs;
  List<Message> brochureList = <Message>[].obs;

  void onInit() {
    // TODO: implement onInit
    getBrochures();
    super.onInit();
  }


  Future<List<Customer>> getBrochures() async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","customer_name"]',
        "limit_page_length": "10000"
      });
      print(response.data);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData
            .map((e) => customerList.add(Customer(
            customerId: e['name'], customerName: e['customer_name'])))
            .toList();
        isLoading(false);
        update();
      }
      return customerList;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
      rethrow;
    }
  }

}
