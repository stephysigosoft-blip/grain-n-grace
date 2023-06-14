import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DailySalesModel.dart';
import '../Utils/Utils.dart';

class ReportController extends GetxController {
  RxBool isLoading = false.obs;
  List<DailySalesData> dailySalesList = <DailySalesData>[].obs;
  String customer = '';
  String fromDate = "";
  String toData = "";
  String itemCode = '';
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  viewDailySalesOrder() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewDailySales;
      Dio dio = Dio();
      var body = {
        "filters":
            '{"customer": "GNGR0075", "from_date": "2022-03-18","to_date": "2022-04-18", "item_name": "Custard Powder - Vanilla Flavour" }'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        DailySalesModel data = DailySalesModel.fromJson(response.data);
        dailySalesList.clear();
        data.message.map((e) => dailySalesList.add(e)).toList();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view daily salesorder:${e.response!.data}');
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

  Future<String> selectMonth(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 1)),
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
}
