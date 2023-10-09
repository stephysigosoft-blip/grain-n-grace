import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/AttendanceModel.dart';
import 'package:grain_n_grace/Model/LeaveApproverModel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

class AttendanceController extends GetxController {
  TextEditingController commentcontroller = TextEditingController();
  TextEditingController button = TextEditingController();

  DateTime today = DateTime.now();
  RxBool isLoading = false.obs;
  List<Datum> attendlist = [];

  // List<employeeData> employeelist = <employeeData>[].obs;

  DateTime? startdateformat;
  var loadMore = false.obs;
  int itemCount = 10;
  int startCount = 0;
  int first_half = 0;
  int second_half = 0;
  int halfday = 0;
  bool checkbox1 = false;
  bool checkbox11 = false;
  bool checkbox3 = false;
  String employee = "";
  String employeecode = "";
  String? todaydate;
  var attendance;

  @override
  void onInit() {
    employeecodefetching();
    todaydate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    Attendance(todaydate!);
    super.onInit();
  }

  Attendance(String date) async {
    attendance = await getSavedObject('attendance');
    var saveddate = await getSavedObject('date');
    print(saveddate);
    print("tttt${attendance}");
    if (saveddate != date) {
      removename('attendance');
      removename('attendance');
      button.text = "START DAY";
    }else if (attendance.toString() == "null") {
        button.text = "START DAY";
      } else {
        button.text = "END DAY";
      }
      update();
    
    print(button.text);
  }

  Addattendance() async {
    print(employeecode);
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.attendance;
      Dio dio = Dio();
      var body = jsonEncode({
        "employee": "${employeecode}",
        "from_date": "${today}",
        "to_date": "${today}",
        "first_half": first_half,
        "second_half": second_half,
        "half_day":halfday,
        "explanation": "${commentcontroller.text}"
      });

      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        showToast("Attendance Added");
        if (checkbox1 == true && checkbox11 == false) {
          savename('date', todaydate);
          savename('attendance', "firsthalf");
        }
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

  getattendence(DateTime? month) async {
    try {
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
        print(response.data);
        return res.message;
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
    }
    return null;
  }

  employeecodefetching() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var empid = await getSavedObject("employeeCode");
      print(empid);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.LeaveApprover;
      Dio dio = Dio();
      var body = {
        "filters": '{"user_id": "${empid}","limit":"15","start":"0"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      if (response.statusCode == 200) {
        print(response.data);
        LeaveApproverModel res = LeaveApproverModel.fromJson(response.data);
        employeecode = res.message.first.employee;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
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

//   Future<List<employeeData>> fetchemployee() async {
//     try {
//       var token = await getSavedObject("token");
//       var url = ApiConfigs.BASE_URL + ApiEndPoints.employee;
//       print(url);
//       Dio dio = Dio();
//       dio.options.headers["Authorization"] = "$token";
//       var response = await dio.get(url, queryParameters: {
//         "fields": '["name","employee_name"]',
//         "limit_page_length": "10000"
//       });
//       print(url);
//       List<dynamic> jsonData = response.data['data'];
//       print(response.data);
//       if (response.statusCode == 200) {
//         employeelist.clear();
//         jsonData
//             .map((e) => employeelist.add(employeeData(
//                   Code: e['name'],
//                   Name: e['employee_name'],
//                 )))
//             .toList();
//         print(employeelist);
//       }

//       return employeelist;
//     } catch (error) {
//       showErrorMessage(error);
//       rethrow;
//     }
//   }
// }

// class employeeData {
//   String Name;
//   String Code;
//   employeeData({
//     required this.Name,
//     required this.Code,
//   });

  viewSMonthlyAttendance(DateTime? month) async {
    try {
      isLoading(true);
      List<Datum> data = await getattendence(month);
      if (data.isNotEmpty) {
        List<Datum> newList = [];
        for (var e in data) {
          newList.add(e);
        }
        attendlist.addAll(newList);
        print(attendlist.length);
        update();
      }
      print('array length:${attendlist.length}');
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }
}
