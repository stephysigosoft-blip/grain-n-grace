import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Controllers/ExpenseReimbursementController.dart';
import 'package:image_picker/image_picker.dart';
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
  TextEditingController nameController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController fromPlaceController = TextEditingController();
  TextEditingController toPlaceController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  String? formattedDate;
  String employee_code = '';
  bool checkValue=false;
  final ImagePicker picker = ImagePicker();
  File? attachment = null;
  List<Modes> modesList = [];
  List<File?> attachmentslist = [];
  List<ClaimTypes> claimTypeList = [];
  List<Map<String, dynamic>> expensesToSend = [];
  List<String> expenseType=[];
  List<String> dropdownItems=[];
  String fetchDateInitially() {
    var now = DateTime.now();
    var formatter = DateFormat('dd MMM yyyy');
    String formattedDate = formatter.format(now);
    print(formattedDate);
    return formattedDate;
  }

  void addingExpenseTypes() {
    for (var i = 0; i < claimTypeList.length; i++) {
      expenseType.add(claimTypeList[i].expense_type);
    }
  }


  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media, int index) async {
    var img = await picker.pickImage(source: media);
    attachment = File(img!.path);
    print(index);
    if (attachmentslist.length > index) {
      attachmentslist[index] = File(img.path);
    } else {
      while (attachmentslist.length <= index) {
        attachmentslist.add(null);
      }
      attachmentslist[index] = File(img.path);
    }
    update();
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

  void createOfficeExpense(){
    if (dateController.text.isEmpty) {
      showToast("Date Must Not Be Empty");
    }if (fromPlaceController.text.isEmpty) {
      showToast("FromPlace Name Must Not be Empty");
    }if (toPlaceController.text.isEmpty) {
      showToast("Destination Must Not Be Empty");
    }if (fareController.text.isEmpty) {
      showToast("Fare Must Not Be Empty");
    }if (kilometerController .text.isEmpty) {
      showToast("KiloMeter Must Not Be Empty");
    }if (expensesToSend.isEmpty) {
      showToast("Add An Expense");
    }else{
      sendOfficeExpenseEditToBackend(expensesToSend);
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
        "sales_person": nameController.text,
        "department": "Sales - GNG",
        "is_office_visit": 1,
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        List<int> image = [];
        if (attachmentslist != null && i >= 0 && i < attachmentslist.length) {
          if (attachmentslist[i] != null) {
            image = (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
          } else {
            print("Attachment at index $i is null.");
          }
        } else {
          showToast("No image has been added");
          print("Index $i out of range or attachmentslist is null.");
        }
        expenseData["expenses"].add({
          "expense_date": expense["expense_date"] ?? '',
          "amount": expense["amount"] ?? 0,
          "file_type": expense["file_type"] ?? 'jpg',
          "description": expense["description"] ?? 'Expense',
          "attach": image.isNotEmpty ? base64Encode(image) : ''
        });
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

  Future<List<ClaimTypes>> getClaimTypes() async {
    List<ClaimTypes> typeList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getClaimTypes;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
      await dio.get(url, queryParameters: {"limit_page_length": "500"});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        typeList.clear();
        jsonData
            .map((e) =>
            typeList.add(ClaimTypes(expense_type: e['name'], amount: 0.0)))
            .toList();
      }
      claimTypeList = typeList;
      addingExpenseTypes();
      print(expenseType.toString());
      update();
      return typeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }






}