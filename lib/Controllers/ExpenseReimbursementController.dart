import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/GeneralDateFormat.dart';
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

  File? attachment = null;
  List<File?> attachmentslist = [];

  final ImagePicker picker = ImagePicker();
  List<Map<String, dynamic>> expenses = [];
  void onInit() {
    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    // TODO: implement onInit
    getClaimTypes();
    getNameAndDesignation();
    super.onInit();
  }

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media) async {
    var img = await picker.pickImage(source: media);
    attachment = File(img!.path);
    attachmentslist.add(File(img.path));
    /*
    var img = await picker.pickMultiImage();
    attachment = img.map((e) => File(e.path)).toList();
    widget 
    Wrap(
 spacing: 10,
  runSpacing: 10,
  children: List.generate(
    controller.attachment.length,
    (i) => Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
          borderRadius:
              BorderRadius
                  .circular(15),
          image: DecorationImage(
              fit: BoxFit.cover,
              image: FileImage(
                  controller
                          .attachment[
                      i]!))),
    ),
  ),
   ))
    */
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
      // bool status = false;
      // for (int i = 0; i < claimTypeList.length; i++) {
      //   if (claimTypeList[i].amount == 0.0 ||
      //       claimTypeList[i].amount == "0" ||
      //       claimTypeList[i].amount == "") {
      //     showToast("Please enter " + claimTypeList[i].expense_type.toString());
      //     status = false;
      //     break;
      //   } else {
      //     status = true;
      //   }
      // }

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
        createExpense();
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

  createExpense() async {
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy-MM-dd');
    String formattedDate = formatter.format(now);
    print(formattedDate); // 2016-01-25
    showDialog(
        context: Get.context!,
        builder: (context) {
          return Center(
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10),
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator()));
        });
    try {
      isLoading(false);
      update();
      var fileContents = await attachment?.readAsBytes();
      var body = jsonEncode({
        "posting_date": formattedDate,
        "customer": distributor_code.toString(),
        "route": route.toString(),
        // "mode": mode,
        "employee": "$employee_code",
        "attach": base64Encode(fileContents!),
        "expenses": expenses
      });
      print(body);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createExpenseReimbursement;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(
        url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: body,
      );

      log("data " + body.toString());
      if (response.statusCode == 200) {
        print(response.data);
        isLoading(false);
        showToast("Expense reimbursement added successfully");
        Get.back();
        Get.back();
      }
    } catch (error) {
      // claimTypeList.removeAt(claimTypeList.length-1);
      Get.back();
      isLoading(false);
      if (error is DioError) {
        DioError e = error;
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
