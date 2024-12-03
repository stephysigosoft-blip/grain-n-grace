import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ExpenseReimbursementController extends GetxController {
  RxBool isLoading = false.obs;
  List<Message> expenseList = <Message>[].obs;

  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  RxBool isLoading1 = false.obs;
  List<String> dropdownItems=[];

  String from_date = '';
  String to_date = '';

  String route = '';
  String mode = '';
  String distributor_name = '';
  String distributor_code = '';
  String employee_code = '';
  List<String> routeList = [];
  List<Customer> distributorList = [];
  List<Modes> modesList = [];
  List<ClaimTypes> claimTypeList = [];
  Customer? customers;
  Modes? modes;
  DateTime? month;

  TextEditingController fromPlacenameController = TextEditingController();
  TextEditingController toPlacenameController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController daController = TextEditingController();
  TextEditingController mobilebillController = TextEditingController();
  TextEditingController internetXeroxController = TextEditingController();
  TextEditingController couriersOtherController = TextEditingController();

  File? attachment = null;
  List<File?> attachmentslist = [];
  String? formattedDate;

  final ImagePicker picker = ImagePicker();
  List<Map<String, dynamic>> expenses = [];
  List<Map<String, dynamic>> expensesToSend = [];
  List<String> expenseType=["Hotel Bill","Transportaion Bill","Food Bill"];
  void onInit() {
    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    // TODO: implement onInit
    getClaimTypes();
    getNameAndDesignation();
    super.onInit();
  }

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media,int index) async {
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

  CreateExpense() async {
    expenses.clear();
    if (route == '') {
      showToast("Please enter your route");
    } else if (distributor_name == '') {
      showToast("Please enter your distributor name");
    } else if (mode == '') {
      showToast("Please enter your mode");
    } else if (fromPlacenameController.text.toString() == '') {
      showToast("Please enter from place");
    } else if (toPlacenameController.text.toString() == '') {
      showToast("Please enter to place");
    } else if (kilometerController.text.toString() == '') {
      showToast("Please enter kilometer");
    } else if (fareController.text.toString() == '') {
      showToast("Please enter fare");
    } else {
      bool status = true;
      if (status) {
        // claimTypeList.add(ClaimTypes(expense_type: "", amount: 0.0,from: fromPlacenameController.text,kilometer: double.parse(kilometerController.text),expense_mode: mode,to: toPlacenameController.text,fare: double.parse(fareController.text)));
        Map<String, dynamic> expense_data = {
          'expense_type': "Travel",
          // "expense_mode": mode,
          'from': fromPlacenameController.text,
          'kilometer': double.parse(kilometerController.text),
          'to': toPlacenameController.text,
          'amount': double.parse(fareController.text),
        };
        for (int i = 0; i < claimTypeList.length; i++) {
          Map<String, dynamic> data = {
            'expense_type': claimTypeList[i].expense_type,
            'amount': claimTypeList[i].amount,
          };
          expenses.add(data);
        }
        expenses.add(expense_data);
        print(expenses.toString());
      }
    }
  }

  Submit() async {
    if (month == null) {
      showToast("Please choose month");
    }
    // else if (to_date =='') {
    //   showToast("Please choose to date");
    // }
    else {
      viewExpense();
    }
  }

  createExpense(List<Map<String, dynamic>> expensesDataList) async {
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy-MM-dd');
    formattedDate = formatter.format(now);
    print(formattedDate);
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.createExpenseReimbursement;
    Dio dio = new Dio();
    // showDialog(
    //     context: Get.context!,
    //     builder: (context) {
    //       return Center(
    //           child: Container(
    //               decoration: BoxDecoration(
    //                   color: Colors.white, shape: BoxShape.circle),
    //               alignment: Alignment.center,
    //               padding: EdgeInsets.all(10),
    //               width: 50,
    //               height: 50,
    //               child: CircularProgressIndicator()));
    //     });
    try {
      // isLoading(false);
      // update();
      // var fileContents = await attachment?.readAsBytes();
        Map<String, dynamic> expenseData = {
          "sales_person": "$employee_code",
          "department": "Sales - GNG",
          "expenses": []
        };
        for (int i = 0; i < expensesDataList.length; i++) {
          var expense = expensesDataList[i];
          List<int> image = (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
          expenseData["expenses"].add({
            "expense_type": expense["expense_type"],
            "amount": expense["amount"],
            "expense_date": expense["expense_date"],
            "file_type": expense["file_type"],
            "description": expense["description"],
            "attach": base64Encode(image)
          });
        print(expenseData);
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(
        url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: expenseData,
      );
      if (response.statusCode == 200) {
        print(response.data);
        isLoading(false);
        showToast("Expense reimbursement added successfully");
        Get.back();
        Get.back();
      }}
    } catch (error) {
      Get.back();
      isLoading(false);
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      update();
      throw Exception(error);
    }
    return null;
  }

  viewExpenseAPICall() async {
    try {
      isLoading(true);
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";

      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewExpense;
      Dio dio = Dio();
      // var body = {
      //   'filters':
      //   '{"from_date": "$from_date", "to_date":"$to_date","limit":"$itemCount","start":"$startCount"}'
      // };
      var body = {
        "filters":
            '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}", "limit":$itemCount, "start": $startCount}'
      };
      print(url);
      print(body);
      print(token);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print("Expensee${response.data}");
      if (response.statusCode == 200) {
        ViewExpenseReimbursementModel result =
            ViewExpenseReimbursementModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view expense:${e.response?.data}');
        if (e.response?.statusCode == 404) {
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

  viewExpense() async {
    try {
      isLoading1(true);
      List<Message> data = await viewExpenseAPICall();
      if (data.isNotEmpty) {
        List<Message> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        expenseList.addAll(newSalesList);
        update();
      }
      print('array length:${expenseList.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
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
      update();
      return typeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future getNameAndDesignation() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getNameAndDesignation;
      print(url);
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



  Future<void> sendExpenseEditToBackend(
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
        "expense_claim": "HR-EXP-2024-00001-1",
        "posting_date": formattedDate,
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        List<int> image = (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "default_account": expense["default_account"],
          "amount": expense["amount"],
          "attach": base64Encode(image)
        });
      }
      print(expenseData);
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(
        url,
        data: expenseData,
      );
      if (response.statusCode == 200) {
        daController.clear();
        mobilebillController.clear();
        internetXeroxController.clear();
        couriersOtherController.clear();
        print('Expense edit successfully sent to the backend.');
      } else {
        print('Failed to send expense edit: ${response.statusCode}');
      }
    } catch (e) {
      print('Error while sending expense edit: $e');
    }
  }

  void addExpense({
    required String expenseType,
    required String defaultAccount,
    required double amount,
  }) {
    expenses.add({
      "expense_type": expenseType??"",
      "default_account": defaultAccount??"",
      "amount": amount??0,
    });
  }


  void addExpenseToSend({
    required String expenseType,
    required String defaultAccount,
    required double amount,
    required String expenseDate,
    required String fileType,
    required String description,
  }) {
    expensesToSend.add({
      "expense_type": expenseType,
      "default_account": defaultAccount,
      "amount": amount,
      "expense_date": expenseDate,
      "file_type": fileType,
      "description": description,
    });
  }



}





class ClaimTypes {
  dynamic expense_type;
  dynamic amount = 0.0;

  // dynamic from;
  // double kilometer=0.0;
  // dynamic expense_mode;
  // dynamic to;
  // double fare=0.0;

  // ClaimTypes({required this.expense_type,required this.amount,required this.from,required this.kilometer,required this.expense_mode,required this.to,required this.fare});
  ClaimTypes({required this.expense_type, required this.amount});

//    @override
//    String toString(){
//      return '{"expense_type": "$expense_type","amount": "$amount","from": "$from","kilometer": "$kilometer","expense_mode": "$expense_mode","to": "$to","fare": "$fare"}';
// }
}
