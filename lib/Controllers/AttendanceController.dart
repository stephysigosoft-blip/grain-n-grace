import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/AttendanceModel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

class AttendanceController extends GetxController {
  TextEditingController commentcontroller = TextEditingController();
  DateTime today = DateTime.now();
  RxBool isLoading = false.obs;
  List<Datum> attendlist = [];
    List<Datum> dailySalesList = <Datum>[].obs;


    downloadPdf(List<dynamic> itemList, {List<String> title = const <String>[]}) {
    List<List<String>> dataList = [];
    if (itemList.isNotEmpty) {
      dataList.addAll([title]);
      for (var e in itemList) {
        dataList.add(getListItems(e));
      }
    }
    return dataList;
  }
  

  Addattendance() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var code = await getSavedObject('employeeCode');
      var url = ApiConfigs.BASE_URL + ApiEndPoints.attendance;
      Dio dio = Dio();
      print("data${code}");
      var body = jsonEncode({
        "employee": "HRG-00370",
        "from_date": "${today}",
        "to_date": "${today}",
        "first_half": "0",
        "second_half": "0",
        "explanation": "${commentcontroller}"
      });
      print(body);
      print("data${code}");
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        Get.back();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      Get.back();
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  getattendence(String month) async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getattendance;
      Dio dio = Dio();
      var body = {
        "filters":
            '[["attendance_date","between",["${month}" ,"${month}"]]]',
        "fields": '["name", "attendance_date", "status"]',
        "limit_page_length": 50,
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(body);
      if (response.statusCode == 200) {
        AttendanceModel res = AttendanceModel.fromJson(response.data);
        attendlist = res.data;
      }
      print(response.data);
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
  List<String> getListItems(data) {
  List<String> item = [];
  switch (data.runtimeType) {
    case Datum:
      item.add(DateFormat('dd MMM yyyy').format(data.date));
      item.add(data.route);
      item.add(data.customer);
      item.add(data.endcustomer);
      item.add(DateFormat('hh:mm a').format(data.starttime));
      item.add(DateFormat('hh:mm a').format(data.starttime));
      break;
    case Datum:
      item.add(data.itemCode);
      item.add(data.itemName);
      item.add(data.qty);
      break;
  }
  return item;
}


}

