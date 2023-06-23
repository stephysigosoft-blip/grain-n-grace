import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DailySalesModel.dart';
import '../Model/TodayVisitModel.dart';
import '../Utils/Utils.dart';

class ReportController extends GetxController {
  RxBool isLoading = false.obs;
  List<DailySalesData> dailySalesList = <DailySalesData>[].obs;
  List<TodayVisitData> todaysVisitList = <TodayVisitData>[].obs;
  String customer = '';
  String fromDate = "";
  String toData = "";
  String itemName = '';
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  List<String> customerName = <String>[].obs;
  List<String> itemNameList = <String>[].obs;

  viewDailySalesOrder() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewDailySales;
      Dio dio = Dio();
      var body = {
        "filters":
            '{"customer":"${customer}","from_date":"$fromDate","to_date":"$toData","item_name":"${itemName}"}'
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(response.data);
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

  viewTodayVisit() async {
    try {
      isLoading(true);
      update();
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.todayVisit;
      Dio dio = Dio();
      var body = {"filters": '{ "from_date":"$fromDate","to_date": "$toData"}'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(response.data);
        TodaysVisitModel data = TodaysVisitModel.fromJson(response.data);
        todaysVisitList.clear();
        data.message.map((e) => todaysVisitList.add(e)).toList();
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view today visit:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
      update();
    }
    return null;
  }

  downloadPdf(List<dynamic> itemList, {List<String> title = const <String>[]}) {
    List<List<String>> dataList = [];
    if (itemList.isNotEmpty) {
      dataList.addAll([title]);
      List<String> data = [];
      for (var e in itemList) {
        print(e);
        data.addAll(getListItems(e));
      }
      dataList.addAll([data]);
    }
    print(dataList.toString());
    return dataList;
  }
}

List<String> getListItems(data) {
  List<String> item = [];
  switch (data.runtimeType) {
    case TodayVisitData:
      item.add(DateFormat('dd MMM yyyy').format(data.date));
      item.add(data.route);
      item.add(data.customer);
      item.add(data.endcustomer);
      item.add(DateFormat('hh:mm a').format(data.starttime));
      item.add(DateFormat('hh:mm a').format(data.starttime));
      break;
    case DailySalesData:
      item.add(data.itemCode);
      item.add(data.itemName);
      item.add(data.qty);
      break;
  }
  return item;
}
