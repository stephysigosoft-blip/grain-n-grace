

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import '../Configs/ApiConfigs.dart';

class PaymentController extends GetxController {
  TextEditingController paymentAmtController = TextEditingController();
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController remarksController = TextEditingController();



  submitCash() async {
   if(paymentAmtController.text.isEmpty) {
     showToast("Please select payment amount");
   }
   else if(emailAddressController.text.isEmpty) {
     showToast("Please select email address");
   }
   else if(remarksController.text.isEmpty) {
     showToast("Please select remarks");
   }
   else {

     try {
       var token = await getSavedObject("token") ?? "";
       var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentEntry;
       Dio dio = Dio();
       var body = jsonEncode({
        "mode_of_payment" : "Cash",
         "party": "",
         "posting_date" : "",
         "receivers_email_address": "",
         "remarks": "",
         "paid_amount": "",
         "received_amount": "",
         "source_exchange_rate": "",
         "target_exchange_rate": "",
         "paid_to" : ""
       });
       print(body);
       dio.options.headers["Authorization"] = "$token";
       var response = await dio.post(url, data: body);
       print(response.data);
       if (response.statusCode == 200) {
         Get.back();
         showToast("Payment Added Successfully");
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

  }

  submitCheque() async {
    if(paymentAmtController.text.isEmpty) {
      showToast("Please select payment amount");
    }
    else if(emailAddressController.text.isEmpty) {
      showToast("Please select email address");
    }
    else if(remarksController.text.isEmpty) {
      showToast("Please select remarks");
    }
    else {

      try {
        var token = await getSavedObject("token") ?? "";
        var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentEntry;
        Dio dio = Dio();
        var body = jsonEncode({
          "mode_of_payment" : "Cheque",
          "party": "",
          "posting_date" : "",
          "receivers_email_address": "",
          "remarks": "",
          "paid_amount": "",
          "received_amount": "",
          "source_exchange_rate": "",
          "target_exchange_rate": "",
          "paid_to" : ""
        });
        print(body);
        dio.options.headers["Authorization"] = "$token";
        var response = await dio.post(url, data: body);
        print(response.data);
        if (response.statusCode == 200) {
          Get.back();
          showToast("Payment Added Successfully");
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

  }
}