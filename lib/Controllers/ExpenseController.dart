import 'dart:convert';
import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/GeneralDateFormat.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ExpenseController extends GetxController {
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
  List<Modes> modesList = [];
  Customer? customers;
  Modes? modes;
  DateTime? month;

  TextEditingController fromPlacenameController = TextEditingController();
  TextEditingController toPlacenameController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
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
        '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}"}'
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);

      if (response.statusCode == 200) {
        ViewExpenseReimbursementModel result =
        ViewExpenseReimbursementModel.fromJson(response.data);
        return result.message;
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
