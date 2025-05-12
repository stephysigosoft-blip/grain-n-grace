import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Model/LeaveApproverModel.dart';
import 'package:grain_n_grace/Model/LeaveBalanceModel.dart';
import 'package:grain_n_grace/Model/LeaveReportModel.dart';
import 'package:grain_n_grace/Model/LeaveTypeModel.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/LeaveApplication.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

import '../Model/LeaveApplicationModel.dart';

class LeaveController extends GetxController {
  @override
  void onInit() {
    date = DateFormat('dd MMM yyyy').format(DateTime.now());
    LeaveApprover();
    getLeavereason();
    calculateTotalDays();
    super.onInit();
  }

  String date = '';
  RxBool isLoading = false.obs;
  RxBool isLoadings = false.obs;
  var loadMore = false.obs;
  List<Employee> employeeList =[];

  List<Message> leavelist = [];
  List<Datum> leaveapplicationlist = [];
  List<String> leavetypelist = <String>[].obs;

  LeaveApproverModel? leaveApproverModel;

  String fromDate = "";
  String toData = "";
  String leavetype = "";
  String employee="";
  Employee? employeeName;
  int? totalDays = 0;

  int itemCount = 10;
  int startCount = 0;
  String leave_balance = '';

  RxBool dayleave = false.obs;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController dateinput = TextEditingController();
  TextEditingController dateinput1 = TextEditingController();
  TextEditingController leavereason = TextEditingController();
  TextEditingController leavebalance = TextEditingController();

  void calculateTotalDays() {
    if (dateinput.text.isNotEmpty && dateinput1.text.isNotEmpty) {
      String dateString1 = dateinput1.text;
      String dateString2 = dateinput.text;
      DateTime date1 = DateTime.parse(dateString1);
      DateTime date2 = DateTime.parse(dateString2);
      Duration difference = date2.difference(date1);
      totalDays = difference.abs().inDays + 1;
      if (dateinput.text == dateinput1.text) {
        totalDays = 1;
      }
    } else {
      totalDays = 0;
    }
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

  getLeave() async {
    print("getlave");
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leavereport;
      Dio dio = Dio();
      var body = {
        "filters":
            '{"from_date":"${fromDateController.text}","to_date":"${toDateController.text}","leave_type":"${leavetype}","limit":"$itemCount","start":"$startCount"}',
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(body);
      if (response.statusCode == 200) {
        LeaveReportmodel data = LeaveReportmodel.fromJson(response.data);
        return data.message;
      }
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

  getLeaveApplication() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leaveapplication;
      print(url);
      Dio dio = Dio();
      print(token);
      var body = {
        "fields": '["*"]',
        "filters": '[["leave_type","=","${leavetype}"],["employee","=","${employee}"]]',
        "limit_page_length": 10
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print("res${response.data}");
      if (response.statusCode == 200) {
        LeaveApplicationModel res =
            LeaveApplicationModel.fromJson(response.data);
        return res.data;
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response);
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    }
    return null;
  }

  LeaveApplication(
    String employee,
    String leave_approver,
  ) async {
    try {
      String currentdate = DateFormat('yyyy-MM-dd').format(DateTime.now());
      var token = await getSavedObject("token") ?? "";
      var company = await getSavedObject("companyname");
      print(company);
      print(leave_approver);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.addleaveapplication;
      Dio dio = Dio();
      var body = jsonEncode({
        "employee": employee,
        "leave_type": "${leavetype}",
        "from_date": "${dateinput.text}",
        "company": company,
        "to_date": "${dateinput1.text}",
        "status": "Open",
        "leave_approver": leave_approver,
        "posting_date": currentdate,
        "total_leave_days": totalDays.toString(),
        "half_day": '${dayleave.value ? 1 : "0"}',
        "description": "${leavereason.text}",
        "leave_balance": "${leavebalance.text}"
      });

      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        Get.back();
        showToast("Leave Added Successfully");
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
      print(error.toString());
      throw Exception(error);
    } finally {}
    return null;
  }

  getLeavereason() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leavetype;
      Dio dio = Dio();
      var body = {"imit_page_length": 500};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        // LeaveTypeModel res = LeaveTypeModel.fromJson(response.data);
        // leavetypelist.assignAll(res.data.map((data) => data.name).toList());

        response.data['message'].map((e) => leavetypelist.add(e)).toList();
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

  LeaveApprover() async {
    try {
      isLoadings(true);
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
      print(response.data);
      if (response.statusCode == 200) {
        print(response.data);
        LeaveApproverModel res = LeaveApproverModel.fromJson(response.data);
        leaveApproverModel = LeaveApproverModel(message: res.message);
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
      isLoadings(false);
    }
    return null;
  }

  viewleaves() async {
    try {
      isLoading(true);
      List<Message> data = await getLeave();
      if (data.isNotEmpty) {
        List<Message> newList = [];
        for (var e in data) {
          newList.add(e);
        }
        leavelist.addAll(newList);
        print(leavelist);
        update();
      }
      print('array length:${leavelist.length}');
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

  viewleaveapplication() async {
    try {
      isLoading(true);
      List<Datum> data = await getLeaveApplication();
      if (data.isNotEmpty) {
        List<Datum> newList = [];
        for (var e in data) {
          newList.add(e);
        }
        leaveapplicationlist.addAll(newList);
        update();
      }
      print('array length:${leavelist.length}');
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

  viewLeavebalance(
    String employee,
  ) async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.leaveBalanceList;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      var body = {
        "leave_type": leavetype,
        "limit": "50",
        "start": "0",
        "to_date": dateinput1.text,
        "from_date": dateinput.text,
        "employee": employee
      };

      print(url);
      print(token);
      print("Body : " + body.toString());
      Response response = await dio.get(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        print("res:${response.data['message']}");
        if (response.data['message'].runtimeType == List<dynamic>) {
          if (response.data['message'].isNotEmpty) {
            print(
                'leave balance ${response.data['message'][0]['leave_balance']}');
            leavebalance.text =
                response.data['message'][0]['leave_balance'].toString();
          }
        } else {
          leavebalance.text = response.data['message'].toString();
        }
        update();
      }
    } catch (e) {
      if (e is DioException) {
        showToast(e.response?.data['exception']);
      } else {
        showToast(e.toString());
      }
      print(e.toString());
    }
  }
}
