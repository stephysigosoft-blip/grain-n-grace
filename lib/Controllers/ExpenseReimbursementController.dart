import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';
import 'package:image_picker/image_picker.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';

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
  List<String> routeList = [];
  List<Customer> distributorList = [];
  List<String> modesList = [];
  Customer? customers;

  TextEditingController fromPlacenameController = TextEditingController();
  TextEditingController toPlacenameController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  TextEditingController dAController = TextEditingController();
  TextEditingController hotelBillController = TextEditingController();
  TextEditingController internetController = TextEditingController();
  TextEditingController courierController = TextEditingController();
  TextEditingController designationController =  TextEditingController();
  TextEditingController nameController =  TextEditingController();
  TextEditingController dateController =  TextEditingController();

  File? attachment = null;
  final ImagePicker picker = ImagePicker();
  List<Map<String, dynamic>> expenses = [];
  void onInit() {
    dateController.text = getDateFromTimeSTamp(DateTime.now().toString());
    // TODO: implement onInit
    super.onInit();
  }

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media) async {
    var img = await picker.pickImage(source: media);
    // image = img;
    attachment = File(img!.path);
    update();
  }

  CreateExpense() async {
    if (route=='') {
      showToast("Please enter your route");
    }else  if (distributor_name=='') {
      showToast("Please enter your distributor name");
    }else if (mode=='') {
      showToast("Please enter your mode");
    }
    else if (fromPlacenameController.text.toString()=='') {
      showToast("Please enter from place");
    }else if (toPlacenameController.text.toString()=='') {
      showToast("Please enter to place");
    }else if (kilometerController.text.toString()=='') {
      showToast("Please enter kilometer");
    }else if (fareController.text.toString()=='') {
      showToast("Please enter fare");
    }else if (dAController.text.toString()=='') {
      showToast("Please enter DA");
    }else if (hotelBillController.text.toString()=='') {
      showToast("Please enter hotel bill");
    }else if (internetController.text.toString()=='') {
      showToast("Please enter Internet/Xerox");
    }else if (courierController.text.toString()=='') {
      showToast("Please enter Courier/Others");
    }
    else{
      Map<String, dynamic> data = {
        "expense_type": "Bike",
        "from": fromPlacenameController.text.toString(),
        "to": toPlacenameController.text.toString(),
        "kilometer": kilometerController.text.toString(),
        "fare_per_kilometer": fareController.text.toString(),
        "attach": attachment.toString()
      };

      Map<String, dynamic> data1 = {
        "expense_type": "DA",
        "amount": dAController.text.toString(),
      };
      Map<String, dynamic> data2 = {
        "expense_type": "Hotel Bill",
        "amount": hotelBillController.text.toString(),
      };

      Map<String, dynamic> data3 = {
        "expense_type": "Internet/xerox",
        "amount": internetController.text.toString(),
      };

      Map<String, dynamic> data4 = {
        "expense_type": "Couriers/Others",
        "amount": courierController.text.toString(),
      };
      expenses.add(data);
      expenses.add(data1);
      expenses.add(data2);
      expenses.add(data3);
      expenses.add(data4);
      print(expenses.toString());
      createExpense();
    }
  }

  Submit() async {
    if (from_date=='') {
      showToast("Please choose from date");
    }else if (to_date =='') {
      showToast("Please choose to date");
    }else{
      viewExpense();
    }
  }

  createExpense() async {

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
      var body = jsonEncode({
        "customer": distributor_code.toString(),
        "route": route.toString(),
        "expenses": expenses.toString(),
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
      // CreatePrimaryCustomerModel requests =
      //     CreatePrimaryCustomerModel.fromJson(response.data);

      log("data " + body.toString());
      if (response.statusCode == 200) {
        isLoading(false);
        showToast("Expense reimbursement added successfully");
        Get.back();
        Get.back();
      }
    } catch (error) {
      Get.back();
      isLoading(false);
      if (error is DioError) {
        DioError e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(
              e.response?.data['exception']);
        }
      }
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
      var body = {
        'filters':
        '{"from_date": "$from_date", "to_date":"$to_date","limit":"$itemCount","start":"$startCount"}'
      };
      // var body = {
      //   'filters': '{"customer_name": "","territory": ""}'
      // };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        ViewExpenseReimbursementModel result =
        ViewExpenseReimbursementModel.fromJson(response.data);
        // customerList = result.message;
        return result.message;
        // for(int i =40;i<41;i++){
        //   customerList.add(requests.message[i]);
        // }
        isLoading(false);
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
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
