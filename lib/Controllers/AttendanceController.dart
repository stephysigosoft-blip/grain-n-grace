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
  DateTime? startdateformat;
  var loadMore = false.obs;
   int itemCount = 10;
   int startCount = 0;
   int first_half = 1;
   int second_half =0;
  bool checkbox1 = true;
  bool checkbox11 = false;
  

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
        "first_half": first_half,
        "second_half":second_half,
        "explanation": "${commentcontroller.text}"
      });
      print("rrrr${first_half}");
      print("sss${second_half}");
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        showToast("Attendance Added");
        if(checkbox1==true && checkbox11== false){
        savename('attendance',"firsthalf");
        }else if(checkbox11== true){
        removename('attendance');
        }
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

  getattendence(DateTime? month) async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getattendance;
      Dio dio = Dio();
      var body = {
        "filters":
            '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month)}","limit":"${itemCount}","start":"${startCount}"}',
        //     '[["attendance_date","between",["${startdate}" ,"${endDate}"]]]',
        // "fields": '["name", "attendance_date", "status"]',
       //  "limit_page_length": 50,
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(body);
      if (response.statusCode == 200) {
        AttendanceModel res = AttendanceModel.fromJson(response.data);
        attendlist = res.message;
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
}
