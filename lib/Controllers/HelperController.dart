import 'package:dio/dio.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';

class HelperContrller extends GetxController {
  Future<List<String>> getDistributors() async {
    List<String> distributorList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {"fields": '["name"]'});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        distributorList.clear();
        jsonData.map((e) => distributorList.add(e['name'])).toList();
      }
      return distributorList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<List<String>> getRoutes() async {
    List<String> routeList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getRoutes;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {"fields": '["name"]'});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        routeList.clear();
        jsonData.map((e) => routeList.add(e['name'])).toList();
      }
      return routeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<List<String>> getItemCode() async {
    List<String> itemCodeList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {'fields': '["item_code"]'});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        itemCodeList.clear();
        jsonData.map((e) => itemCodeList.add(e['item_code'])).toList();
      }
      return itemCodeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<List<String>> getItemName() async {
    List<String> itemName = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {"fields": '["item_name"]'});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        itemName.clear();
        jsonData.map((e) => itemName.add(e['item_name'])).toList();
      }
      return itemName;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<List<String>> getCustomerName() async {
    List<String> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {"fields": '["customer_name"]'});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['customer_name'])).toList();
      }
      return customerList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }
}
