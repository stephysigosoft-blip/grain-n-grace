import 'dart:convert';
import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Model/ExpenseReportModel.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/GeneralDateFormat.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ExpenseController extends GetxController {
  RxBool isLoading = false.obs;
  List<Expence> expenseList = <Expence>[].obs;
 TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
 String fromDate = "";
  String toData = "";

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
  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  RxBool isLoading1 = false.obs;

  String from_date = '';
  String to_date = '';

 


  TextEditingController dateController =  TextEditingController();

  void onInit() {
    dateController.text = getDateFromTimeSTamp(DateTime.now().toString());
    super.onInit();
  }


  viewExpenseAPICall() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewExpensereport;
      Dio dio = Dio();
      var body = {
        'filters':
        '{"from_date":"2023-05-01","to_date":"2023-09-31","limit":"${itemCount}","start":"${startCount}"}'
      };
      // var body = {
      //   "filters":
      //   '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}"}'
      // };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
       print(response.data);
      if (response.statusCode == 200) {
        ViewExpensereport result =
        ViewExpensereport.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view expense:${e.response!.data}');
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

  viewExpense() async {
    try {
      isLoading1(true);
      List<Expence> data = await viewExpenseAPICall();
      if (data.isNotEmpty) {
        List<Expence> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        expenseList.addAll(newSalesList);
        update();
      }
      print('array length:${expenseList.length}');
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view expense:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading1(false);
    }
    return null;
  }


}
