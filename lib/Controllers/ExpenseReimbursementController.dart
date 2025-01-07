import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Model/GetExpenseReimbursementModel.dart';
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
  List<String> dropdownItems = [];
  List<GetExpenseClaim> editExpenseItems = [];

  String from_date = '';
  String to_date = '';
  String customer = "";
  bool checkValue=false;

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
  String? formatteddateToSend;
  List<String> employeeList = [];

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
  List<String> expenseType = [];
  final ImagePicker picker = ImagePicker();
  List<Map<String, dynamic>> expenses = [];
  List<Map<String, dynamic>> expensesToSend = [];

  void onInit() {
    dateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    expensesToSend.clear();
    expenseType.clear();
    attachmentslist.clear();
    super.onInit();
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

  CreateExpense() async {
    expenses.clear();
    if (dateController.text.isEmpty) {
      showToast("Date Must Not Be Empty");
    }
    if (fromPlacenameController.text.isEmpty) {
      showToast("From Place Must Not Be Empty");
    }
    if (kilometerController.text.isEmpty) {
      showToast("Please Enter The Kilometer");
    }
    if (toPlacenameController.text.toString() == '') {
      showToast("Please enter to place");
    }
    if (fareController.text.toString() == '') {
      showToast("Please enter fare");
      if (expensesToSend.isEmpty) {
        showToast("Add An Expense ");
      }
    } else {
      createExpense(expensesToSend);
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

  void addingExpenseTypes() {
    for (var i = 0; i < claimTypeList.length; i++) {
      expenseType.add(claimTypeList[i].expense_type);
    }
  }

  // void addingExpenseTypes() {
  //   for (var i = 0; i < claimTypeList.length; i++) {
  //     expenseType.add(claimTypeList[i].expense_type);
  //   }
  // }

  createExpense(List<Map<String, dynamic>> expensesDataList) async {
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.createExpenseReimbursement;
    print(expensesDataList);
    Dio dio = new Dio();
    try {
      Map<String, dynamic> expenseData = {
        "sales_person": "$employee_code",
        "designation": "Sales Executive",
        "route": route.toString(),
        "mode": "Bike",
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        List<int> image = [];
        if (attachmentslist != null && i >= 0 && i < attachmentslist.length) {
          if (attachmentslist[i] != null) {
            image = (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
          }
        } else {
          showToast("No image Has been added");
          print("Index out of range or attachmentslist is null.");
        }
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "amount": expense["amount"],
          "expense_date": expense["expense_date"],
          "file_type": expense["file_type"],
          "description": expense["description"],
          "from": expense["from"],
          "kilometer": expense["kilometer"],
          "is_vehicle": expense["is_vehicle"],
          "to": expense["to"],
          "expense_mode": expense["expense_mode"],
          "custom_fare": expense["custom_fare"],
          "fare_per_kilometer": expense["fare_per_kilometer"],
          "attach": base64Encode(image),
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
        }
      }
    } catch (error) {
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
      addingExpenseTypes();
      print(expenseType.toString());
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
        List<int> image =
            (await attachmentslist[i]?.readAsBytes())?.toList() ?? [];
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
      "expense_type": expenseType ?? "",
      "default_account": defaultAccount ?? "",
      "amount": amount ?? 0,
    });
  }

  void addExpenseToSend({
    required String expenseType,
    required double amount,
    required String expenseDate,
    required String fileType,
    required String description,
    required String from,
    required String kilometer,
    required String isVehicle,
    required String to,
    required String expenseMode,
    required String customFare,
    required String farePerKilometer,
  }) {
    expensesToSend.add({
      "expense_type": expenseType,
      "amount": amount,
      "expense_date": expenseDate,
      "file_type": fileType,
      "description": description,
      "from": from,
      "kilometer": kilometer,
      "is_vehicle": isVehicle,
      "to": to,
      "expense_mode": expenseMode,
      "custom_fare": customFare,
      "fare_per_kilometer": farePerKilometer,
    });
  }

  List<GetExpenseClaim> expenseClaimList = [];
  bool isLoading2 = true;

  Future fetchExpenseClaims() async {
    var token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.expenseClaim;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    final Dio dio = Dio();
    Map<String, dynamic> queryParams = {
      'filters': jsonEncode({"name": "HR-EXP-2024-00022"}),
      'fields': jsonEncode(["*"])
    };
    try {
      isLoading2 = true;
      dio.options.headers['authorization'] = basicAuth;
      final response = await dio.get(url, queryParameters: queryParams);
      if (response.statusCode == 200) {
        print(response);
        List<dynamic> data = response.data['data'];
        expenseClaimList = data.map((json) {
          return GetExpenseClaim.fromJson(json);
        }).toList();
        nameController.text = expenseClaimList.first.name.toString();
        designationController.text = expenseClaimList.first.designation != null
            ? expenseClaimList.first.designation.toString()
            : "";
        String formattedDate = DateFormat('dd MMM yyyy')
            .format(DateTime.parse(expenseClaimList.first.postingDate ?? ""));
        dateController.text = formattedDate;
        route = expenseClaimList.first.route != null
            ? expenseClaimList.first.route.toString()
            : "";
        for (int i = 0; i < distributorList.length; i++) {
          if (distributorList[i].customerName ==
              expenseClaimList.first.customer) {
            customers = distributorList[i];
          }
        }
        for (int i = 0; i < modesList.length; i++) {
          if (modesList[i].name ==
              expenseClaimList.first.mode) {
            modes = modesList[i];
          }
        }
      } else {
        throw Exception('Failed to load expense claims');
      }
    } on DioException catch (e) {
      handleStatusCode(e.response?.statusCode ?? 100);
      print('Error: $e');
      throw Exception('Failed to fetch expense claims');
    } finally {
      isLoading2 = false;
      update();
    }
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
