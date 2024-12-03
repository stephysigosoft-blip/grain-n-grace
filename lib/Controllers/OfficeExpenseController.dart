import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class OfficeExpenseController extends GetxController {

  @override
  void onInit() {
    dateController.text=fetchDateInitially();
    super.onInit();
  }

  TextEditingController dateController =TextEditingController();
  TextEditingController nameController = TextEditingController(text: "hi");
  TextEditingController designationController = TextEditingController();

  String? formattedDate;
  String employee_code = '';

  List<Modes> modesList = [];
  List<File?> attachmentslist = [];
  List<Map<String, dynamic>> expensesToSend = [];
  List<String> expenseType=["Hotel Bill","Transportaion Bill","Food Bill"];
  List<String> dropdownItems=[];
  String fetchDateInitially() {
    var now = DateTime.now();
    var formatter = DateFormat('yyyy-MM-dd');
    String formattedDate = formatter.format(now);
    print(formattedDate);
    return formattedDate;
  }


  Future getNameAndDesignation() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getNameAndDesignation;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url);
      print(url);
      print(response.data);
      if (response.statusCode == 200) {
        if ((response.data is Map && response.data.containsKey("message")) &&
            response.data['message'].isNotEmpty) {
          var name = response.data['message']['employee_name'];
          employee_code = response.data['message']['name'] ?? "";
          var designation = response.data['message']['designation'];
          nameController.text = name.toString();
          designationController.text = designation.toString();
        }
      }
      update();
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }




  Future<void> sendOfficeExpenseEditToBackend(
      List<Map<String, dynamic>> expensesDataList) async {
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy-MM-dd');
    formattedDate = formatter.format(now);
    print(formattedDate);
    var token = await getSavedObject("token");
    final Dio dio = Dio();
    try {
      String url =
          ApiConfigs.BASE_URL + ApiEndPoints.postEditExpenseReimbursement;
      Map<String, dynamic> expenseData = {
        "sales_person": "",
        "department": "",
        "is_office_visit": 1,
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        if (i < attachmentslist.length && attachmentslist[i] != null) {
          List<int> image = (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
          expenseData["expenses"].add({
            "expense_date": expense["expense_date"] ?? '',
            "amount": expense["amount"] ?? 0,
            "file_type": expense["file_type"] ?? 'jpg',
            "description": expense["description"] ?? 'Expense',
            "attach": base64Encode(image)
          });
        } else {
          expenseData["expenses"].add({
            "expense_date": expense["expense_date"] ?? '',
            "amount": expense["amount"] ?? 0,
            "file_type": expense["file_type"] ?? 'jpg',
            "description": expense["description"] ?? 'Expense',
            "attach": ''
          });
        }
      }
      print(expenseData);
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(
        url,
        data: expenseData,
      );
      if (response.statusCode == 200) {
        print('Expense edit successfully sent to the backend.');
      } else {
        print('Failed to send expense edit: ${response.statusCode}');
      }
    } catch (e) {
      print('Error while sending expense edit: $e');
    }
  }




  void addExpenseToSend({
    required String expenseDate,
    required String amount,
    required String expenseType,
    required String fileType,
    required String description,
  }) {
    expensesToSend.add({
      "expense_date": expenseDate,
      "amount": amount,
      "expense_type": expenseType,
      "ile_type": fileType,
      "description": description,
    });
  }


  void assigningValuesInitially(){
    if(nameController.text.trim().isEmpty){
     showToast("User Name is Empty");
    }if(designationController.text.trim().isEmpty){
      showToast("Designation is Empty");
    }if(dateController.text.trim().isEmpty){
      showToast("Date is Empty");
    }if(expensesToSend.isEmpty){
      showToast("Add a Expense Type");
    }else{
      sendOfficeExpenseEditToBackend(expensesToSend);
    }
  }



}