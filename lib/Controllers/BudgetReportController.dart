
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Model/BudgetModel.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';

class BudgetReportController extends GetxController {
  RxBool isLoading = false.obs;
  List<Budgetdata> budgetList = <Budgetdata>[].obs;

  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  RxBool isLoading1 = false.obs;

  DateTime? month;

  TextEditingController dateController = TextEditingController();

  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Submit() async {
    if (month == null) {
      showToast("Please choose month");
    }
    // else if (to_date =='') {
    //   showToast("Please choose to date");
    // }
    else {
      viewBudgets();
    }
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



  viewBudgetsAPICall() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewBudget;
      Dio dio = Dio();
      // var body = {
      //   'filters':
      //   '{"from_date": "$from_date", "to_date":"$to_date","limit":"$itemCount","start":"$startCount"}'
      // };
      var body = {
        "filters":
            '{"limit":"$itemCount","start":"$startCount","month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}"}'
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        BudgetModel result = BudgetModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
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

  viewBudgets() async {
    try {
      isLoading1(true);
      List<Budgetdata> data = await viewBudgetsAPICall();
      print("ddd$data");
      if (data.isNotEmpty) {
        List<Budgetdata> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        budgetList.addAll(newSalesList);
        update();
      }
      print('array length:${budgetList.length}');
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


