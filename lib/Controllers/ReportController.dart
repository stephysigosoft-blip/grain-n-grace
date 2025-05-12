import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    hide Message;
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Model/AttendanceModel.dart';
import 'package:grain_n_grace/Model/BudgetModel.dart';
import 'package:grain_n_grace/Model/CustomerListModel.dart';
import 'package:grain_n_grace/Model/ExpenseReportModel.dart';
import 'package:grain_n_grace/Model/ItemwiseForecast.model.dart';
import 'package:grain_n_grace/Model/LeaveReportModel.dart';
import 'package:intl/intl.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:permission_handler/permission_handler.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ChefPerformance.dart';
import '../Model/DailySalesModel.dart';
import '../Model/PrimaryOrderListModel.dart';
import '../Model/SecondaryOrderListModel.dart';
import '../Model/TodayVisitModel.dart';
import '../Utils/Utils.dart';

class ReportController extends GetxController {
  RxBool isLoading = false.obs;
  List<DailySalesData> dailySalesList = <DailySalesData>[].obs;
  List<TodayVisitData> todaysVisitList = <TodayVisitData>[].obs;
  List<CustomerListData> customerList = <CustomerListData>[].obs;
  List<PrimaryOrderListData> primaryOrderList = <PrimaryOrderListData>[].obs;
  List<SecondaryOrderListData> secondaryOrderList =
      <SecondaryOrderListData>[].obs;
  List<ChefData> chefsList = <ChefData>[].obs;
  List<Employee> employeeList =[];

  String customer = '';
  String fromDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String toData = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String itemName = '';
  String chefName = '';
  String feedback = '';
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  ({int year, String month}) record = (
    year: DateTime.now().year,
    month: DateFormat("MMMM").format(DateTime.now()),
  );

  List<String> customerName = <String>[].obs;
  List<String> itemNameList = <String>[].obs;
  List<String> chefNameList = <String>[].obs;
  List<Customer> customerNameAndId = <Customer>[].obs;

  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;

  viewDailySalesOrder() async {
    try {
      isLoading(true);
      List<DailySalesData> data = await viewDailySalesAPICall();
      if (data.isNotEmpty) {
        dailySalesList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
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
      print(formattedDate);
      return formattedDate;
    } else {
      return "";
    }
  }

  Future<String> monthPicker(BuildContext context) async {
    var date = await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    );
    if (date != null) {
      record = (
        month: DateFormat('MMMM').format(date),
        year: int.parse(DateFormat('yyyy').format(date))
      );
      return DateFormat('MMM yyyy').format(date);
    } else {
      return '';
    }
  }

  viewTodayVisit() async {
    try {
      isLoading(true);
      List<TodayVisitData> data = await viewTodayVisitAPICall();
      if (data.isNotEmpty) {
        todaysVisitList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view today visit:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error.toString());
    } finally {
      isLoading(false);
      update();
    }
    return null;
  }

  Future<bool> requestFileStoragePermission() async {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    String release = androidInfo.version.release;
    if (int.parse(release) < 13) {
      PermissionStatus status = await Permission.storage.status;
      if (status.isDenied) {
        status = await Permission.storage.request();
        if (status.isGranted) {
          return true;
        } else {
          return false;
        }
      } else if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        openAppSettings();
        return false;
      }
      return false;
    }
    return true;
  }

  downloadPdf(List<dynamic> itemList,
      {List<String> title = const <String>[]}) async {
    try {
      if (await requestFileStoragePermission()) {
        List<List<String>> dataList = [];
        if (itemList.isNotEmpty) {
          dataList.addAll([title]);
          for (var e in itemList) {
            dataList.add(getListItems(e));
          }
        }
        return dataList;
      }
    } catch (e) {
      showToast("Oops Something went wrong try again later");
    }
  }

  viewTodayVisitAPICall() async {
    update();
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.todayVisit;
    Dio dio = Dio();
    var body = {
      "filters":
          '{"from_date":"$fromDate","to_date": "$toData","limit":$itemCount,"start":$startCount}'
    };
    print("url $url");
    print('body:$body');
    dio.options.headers["Authorization"] = "$token";
    var response = await dio.get(url, queryParameters: body);
    print("response ${response.data['message']}");
    if (response.statusCode == 200) {
      TodaysVisitModel data = TodaysVisitModel.fromJson(response.data);
      return data.message;
    }
  }

  viewDailySalesAPICall() async {
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.viewDailySales;
    Dio dio = Dio();
    var body = {
      "filters":
          '{"customer":"$customer","from_date":"$fromDate","to_date":"$toData","item_name":"$itemName","limit":$itemCount,"start":$startCount}'
    };
    // var body = {
    //   "filters":
    //       '{"customer":"","from_date":"2022-03-18","to_date":"2022-04-18","item_name":"","limit":$itemCount,"start":$startCount}'
    // };
    print(body);
    dio.options.headers["Authorization"] = "$token";
    var response = await dio.get(url, queryParameters: body);
    if (response.statusCode == 200) {
      print(jsonEncode(response.data));
      DailySalesModel result = DailySalesModel.fromJson(response.data);
      return result.message;
    }
  }

  viewChefPerfomanceAPICall() async {
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.viewchefPerfomace;
    Dio dio = Dio();
    var body = {
      "filters":
          '{"from_date":"$fromDate","to_date":"$toData","chef":"$chefName","feedback":"$feedback"}'
    };
    // var body = {
    //   "filters":
    //       '{"customer":"","from_date":"2022-03-18","to_date":"2022-04-18","item_name":"","limit":$itemCount,"start":$startCount}'
    // };
    print('body:$body');
    dio.options.headers["Authorization"] = "$token";
    var response = await dio.get(url, queryParameters: body);
    if (response.statusCode == 200) {
      print('chef peromacr${response.data}');
      ChefPerfomaceModel result = ChefPerfomaceModel.fromJson(response.data);
      return result.message;
    }
  }

  viewChefPerfomance() async {
    try {
      isLoading(true);
      List<ChefData> data = await viewChefPerfomanceAPICall();
      if (data.isNotEmpty) {
        chefsList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view chef perfomace:${e.response!.data}');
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

  viewCustomerList() async {
    try {
      isLoading(true);
      List<CustomerListData> data = await viewCustomerListAPICall();
      if (data.isNotEmpty) {
        customerList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view chef perfomace:${e.response!.data}');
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

  viewCustomerListAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewCustomerList;
      Dio dio = Dio();
      var body = {
        "fields":
            '["name","territory","primary_address","customer_name","mobile_no","customer_primary_address","customer_primary_contact","customer_group"]',
        'filters': '{"name": "$customer"}'
      };
      print('body:$body');
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print('chef peromacr${response.data}');
        CustomerListModel result = CustomerListModel.fromJson(response.data);
        return result.data;
      }
    } catch (e) {
      throw e;
    }
  }

  viewPrimaryList() async {
    try {
      isLoading(true);
      update();
      List<PrimaryOrderListData> data = await viewPrimaryOrderListAPICall();
      if (data.isNotEmpty) {
        primaryOrderList.clear();
        primaryOrderList.addAll(data);
        primaryOrderList.sort((a, b) {
          return a.transactionDate!.compareTo(b.transactionDate!);
        });
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view primary order list:${e.response!.data}');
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

  viewPrimaryOrderListAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.primaryOrderList;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"month":"${record.month}","year":"${record.year}","customer_name":"$customer","limit":"$itemCount","start":"$startCount"}'
      };
      print('body:$body');
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        PrimaryOrderListModel result =
            PrimaryOrderListModel.fromJson(response.data);
        return result.message;
      }
    } catch (e) {
      if (e is DioException) {
        print(e.response?.data);
      }
      throw e;
    }
  }

  viewSecondaryList() async {
    try {
      isLoading(true);
      update();
      List<SecondaryOrderListData> data = await viewSecondaryOrderListAPICall();
      if (data.isNotEmpty) {
        secondaryOrderList.clear();
        secondaryOrderList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view secondary order:${e.response!.data}');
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

  viewSecondaryOrderListAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.secondaryOrderList;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"month":"${record.month}","year":"${record.year}","customer_name": "$customer","item_name":"$itemName","limit":"$itemCount","start":"$startCount"}'
      };
      print('body:$body');
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        SecondaryOrderListModel result =
            SecondaryOrderListModel.fromJson(response.data);
        return result.message;
      }
    } catch (e) {
      if (e is DioException) {
        showToast(e.response!.data['exception']);
        print(e.response?.data);
      }
      throw e;
    }
  }
}

List<String> getListItems(data) {
  List<String> item = [];
  try {
    switch (data.runtimeType) {
      case TodayVisitData:
        item.add(DateFormat(data.date == null ? "No result" : 'dd MMM yyyy')
            .format(data.date));
        item.add(data.route ?? "No result");
        item.add(data.customer ?? "No result");
        item.add(data.endcustomer ?? "No result");
        item.add(data.starttime == null
            ? "No result"
            : DateFormat('hh:mm a').format(data.starttime));
        item.add(data.endtime == null
            ? "No result"
            : DateFormat('hh:mm a').format(data.endtime));
        break;
      case DailySalesData:
        item.add(data.itemCode ?? "No result");
        item.add(data.itemName ?? "No result");
        item.add(data.qty ?? "No result");
        break;
      case Datum:
        item.add(data.attendanceDate == null
            ? "No result"
            : DateFormat('dd MMM yyyy').format(data.attendanceDate));
        item.add(data.status ?? "No result");
        break;
      case Message:
        item.add(data.name ?? "No result");
        item.add(data.employeeId ?? "No result");
        item.add(data.employeeName ?? "No result");
        item.add(data.leaveType ?? "No result");
        item.add(data.fromDate == null
            ? "No result"
            : DateFormat('dd MMM yyyy').format(data.fromDate));
        item.add(data.toDate == null
            ? "No result"
            : DateFormat('dd MMM yyyy').format(data.toDate));
        item.add(data.status ?? "No result");
        item.add(data.totalLeaveDays.toString());
        break;
      case PrimaryOrderListData:
        item.add(data.name ?? "No result");
        item.add(data.customerName ?? "No result");
        item.add(data.transactionDate == null
            ? "No result"
            : DateFormat('dd MMM yyyy').format(data.transactionDate));
        item.add(data.finalAmount ?? "No result");
        item.add(data.status ?? "No result");
        break;
      case SecondaryOrderListData:
        data as SecondaryOrderListData;
        item.add(data.customerName);
        item.add(data.itemName);
        item.add(data.qty);
        item.add(data.finalAmount);
        break;
      case Budgetdata:
        item.add((data as Budgetdata).achieved.toString());
        item.add((data).salesPerson);
        item.add((data).reportTo);
        item.add((data).state ?? "no data");
        item.add((data).target.toString());
        item.add((data).variance.toString());
        break;
      case Expence:
        item.add((data as Expence).employeeName);
        item.add((data).hq);
        item.add((data).designation);
        item.add((data).distributorName);
        item.add(DateFormat('yyyy-MM-dd').format(data.postingDate));
        item.add((data).total.toString());
        item.add((data).amount.toString());
        item.add((data).mode.toString());
        item.add((data).expenseType);
        item.add((data).km.toString());
        item.add((data).fares.toString());
        item.add((data).fromPlace.toString());
        item.add((data).toPlace.toString());
        break;
      case Forecastdata:
        item.add((data as Forecastdata).salesPerson.toString());
        item.add((data).reportTo);
        item.add((data).state);
        item.add((data).itemCode.toString());
        item.add((data).itemName.toString());
        item.add((data).forecastQty.toString());
        item.add((data).achievedQuantity.toString());
        item.add((data).variance.toString());
      case ChefData:
        item.add((data as ChefData).totalDemoDone.toString());
        item.add((data).totalDemoScheduled.toString());
        item.add((data).percentageOfAchievement.toString());
        item.add((data).feedback.toString());
    }
  } catch (e) {
    rethrow;
  }
  return item;
}
