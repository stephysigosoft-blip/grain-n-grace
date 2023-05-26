import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/NewSalesOrderModel.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController gstCategoryController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController routeController = TextEditingController();
  RxBool isLoading = false.obs;


  createPrimaryCustomerSubmit() async {
    if (nameController.text.trim().isEmpty) {
    showToast("Please enter your full name");
    }
    // else  if (taxIdController.text.trim().isEmpty) {
    //   showToast("Please enter your tax id");
    // }else  if (gstCategoryController.text.trim().isEmpty) {
    //   showToast("Please enter your gst category");
    // }
    else  if (addressController.text.trim().isEmpty) {
      showToast("Please enter your primary address and contact details");
    }else  if (mobileController.text.trim().isEmpty) {
      showToast("Please enter your mobile number");
    }
    else{
      createPrimaryCustomerAPI();
    }
  }


  createPrimaryCustomerAPI() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createPrimaryCustomer;
      Dio dio = Dio();
      var body = {
        {
          "naming_series":"GNGE.####",
        "customer_name":nameController.text.trim().toString(),
        "customer_type":"Individual",
        "gst_category": gstCategoryController.text.trim().toString(),
        "customer_group":"Individual",
        "territory":"India",
        "tax_id":taxIdController.text.trim().toString(),
        "tax_category":"Export",
        "default_currency":"INR",
        "primary_address":addressController.text.trim().toString(),
        "email_id":emailIdController.text.trim().toString(),
        "mobile_no":mobileController.text.trim().toString(),
        "route":"Route A",
        "upload_photo": null
        }
      };
      dio.options.headers["Authorization"] = "Bearer $token";
      dio.options.headers['Content-Type'] = 'application/json';
      dio.options.headers["Accept"] = 'application/json';
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        nameController.clear();
        gstCategoryController.clear();
        taxIdController.clear();
        addressController.clear();
        NewSalesOrder requests = NewSalesOrder.fromJson(response.data);
        Get.back();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response!.data);
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  dropDownOnSave(String? value) {
    value = "";
  }

  // viewSalesOrder() async {
  //   try {
  //     isLoading(true);
  //     var token = await getSavedObject("token") ?? "";
  //     var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSalesOrder;
  //     Dio dio = Dio();
  //     var body = {
  //       'filter': {"customer": distributorName, "status": deliveryStatus}
  //     };
  //     dio.options.headers["Authorization"] = "Bearer $token";
  //     dio.options.headers['Content-Type'] = 'application/json';
  //     dio.options.headers["Accept"] = 'application/json';
  //     var response = await dio.get(url, queryParameters: body);
  //     print(response.data);
  //     if (response.statusCode == 200) {
  //       taxController.clear();
  //       dateController.clear();
  //       finalAmountController.clear();
  //       schemeController.clear();
  //       NewSalesOrder requests = NewSalesOrder.fromJson(response.data);
  //       Get.back();
  //     }
  //   } catch (error) {
  //     if (error is DioError) {
  //       DioError e = error;
  //       print('error on view salesorder:${e.response!.data}');
  //       if (e.response!.statusCode == 404) {
  //         showToast("Error 404");
  //       } else {
  //         showToast(e.response!.data['message']);
  //       }
  //     }
  //     throw Exception(error);
  //   } finally {
  //     isLoading(false);
  //   }
  //   return null;
  // }
}
