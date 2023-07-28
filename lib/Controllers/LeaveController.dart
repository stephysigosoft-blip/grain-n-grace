import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/LeaveReportModel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

import '../Model/LeaveApplicationModel.dart';

class LeaveController extends GetxController {
  RxBool isLoading = false.obs;
    RxBool isLoadings = false.obs;

  List<Message> leavelist = [];
  List<Datum> leaveapplicationlist = [];

  String fromDate = "";
  String toData = "";
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  Future<String> selectMonth(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 1000)),
    );
    if (date != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(date);
      return formattedDate;
    } else {
      return "";
    }
  }

  getLeave() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leavereport;
      Dio dio = Dio();
      var body = {
        "filters":
            '{"from_date":"2023-04-03","to_date":"2023-04-08","leave_type":"Leave Without Pay"}',
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(response.data);
      if (response.statusCode == 200) {
        LeaveReportmodel data = LeaveReportmodel.fromJson(response.data);
        leavelist = data.message;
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

  getLeaveApplication() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leaveapplication;
      Dio dio = Dio();
      var body = {
        "filters": '[["leave_type","=","Casual Leave"]]',
        "fields": '["*"]',
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print("kkk${response.data}");
      print(response.statusCode);
      if (response.statusCode == 200) {
        LeaveApplicationModel res = LeaveApplicationModel.fromJson(response.data);
        leaveapplicationlist = res.data;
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
}
