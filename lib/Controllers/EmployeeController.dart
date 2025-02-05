import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class EmployeeController extends GetxController {
  RxBool isLoading = false.obs;
  String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  List<Map<String, dynamic>> todayVisitData = [];

  RxBool single = true.obs;
  RxBool joint = false.obs;
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController toWhomController = TextEditingController();
  String route = "";
  String primaryCustomer = "";
  String secondaryCustomer = '';
  TimeOfDay? startTime;
  TimeOfDay? endTime;

  List<String> distributorList = [];
  List<String> secondaryCustomerList = [];
  List<String> routeList = [];
  List<Customer> thirdCustomer = [];

  List<Customer> customerIdAndName = [];
  List<Customer> secondaryCustomerIdAndName = [];
  @override
  void dispose() {
    endTimeController.dispose();
    startTimeController.dispose();
    super.dispose();
  }

  addDataToTodaysVisitList(Map<String, dynamic> data) {
    todayVisitData.add(data);
    startTime = null;
    endTime = null;
    secondaryCustomer = "";
    primaryCustomer = "";
    endTimeController.clear();
    startTimeController.clear();
    update();
  }

  Future<void> selectDatePicker(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      //2023-03-06
      selectedDate = DateFormat('yyyy-MM-dd').format(date);
      dateController.text = DateFormat('dd MMM yyyy').format(date);
    }
  }

  createTodayVisit() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createTodayVisit;
      Dio dio = Dio();
      Map body = {
        "date": "$selectedDate",
        "route": "$route",
        "single": single.value ? 1 : "0",
        "joint": joint.value ? 1 : "0",
        "todays_visit": todayVisitData,
        "towhom": toWhomController.text
      };

      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      if (response.statusCode == 200) {
        print(response.data);
        showToast("Today's visit added successfully");
        Get.back();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on create today visit:${e.response?.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  Future<TimeOfDay> selectTime(BuildContext context) async {
    TimeOfDay? result =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (result != null) {
      return result;
    } else {
      return TimeOfDay.now();
    }
  }

  onDropDownSave(String? value) {
    value = "";
  }
}
