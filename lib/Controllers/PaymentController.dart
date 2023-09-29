

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Model/PaymentCustomerModel.dart' as CustomerModel;
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/EntryModel.dart';
import 'HelperController.dart';

class PaymentController extends GetxController {
  TextEditingController paymentAmtController = TextEditingController();
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();
  TextEditingController month_controller = TextEditingController();
  final ImagePicker picker = ImagePicker();
  List<String> customerName = [];
  List<String>customerID = [];
  String customerNames = '';
  String customerIDs = '';
  String serverDate = '';
  bool mainLoading = false;
  File? galleryFile;
  List<Message> message = [];
  List<CustomerModel.Message>logs = [];
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  String name = '';
  String type = 'Primary Customer';
  String customerGroup = '';
  String territory = '';
  String image = '';
  String toDate = '',fromDate = '';


  @override
  void onInit() {
    super.onInit();
    assignName();
  }


  assignName() async {
    mainLoading = true;
    await Get.put(HelperContrller()).getCustomerName().then((value) {
      customerName.clear();
      customerID.clear();
      customerNames = '';
      customerIDs = '';
      customerName.addAll(value);
    });
    customerNames = customerName[0];
    getEntry("1");
   mainLoading = false;
    update();
  }



  submitCash() async {
   if(paymentAmtController.text.isEmpty) {
     showToast("Please enter payment amount");
   }
   else if(emailAddressController.text.isEmpty) {
     showToast("Please enter  email address");
   }
  else if (!RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$').hasMatch(emailAddressController.text)) {
     showToast("Please enter email address");
   }
   else if(remarksController.text.isEmpty) {
     showToast("Please enter remarks");
   }
   else {

     try {
       var token = await getSavedObject("token") ?? "";
       var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentEntry;
       Dio dio = Dio();
       var body = jsonEncode({
        "mode_of_payment" : "Cash",
         "party": customerNames,
         "posting_date" : serverDate,
         "receivers_email_address": emailAddressController.text,
         "remarks": remarksController.text,
         "paid_amount": int.parse(paymentAmtController.text),
         "received_amount": int.parse(paymentAmtController.text),
         "source_exchange_rate": 1.0,
         "target_exchange_rate": 1.0,
       });
       print(body);
       dio.options.headers["Authorization"] = "$token";
       var response = await dio.post(url, data: body);
       print(response.data);
       if (response.statusCode == 200) {
         Get.back();
         showToast("Payment Added Successfully");
         Get.delete<PaymentController>();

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
      showToast("Please enter payment amount");
    }
    else if(emailAddressController.text.isEmpty) {
      showToast("Please enter email address");
    }
    else if (!RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$').hasMatch(emailAddressController.text)) {
      showToast("Please enter email address");
    }
    else if(remarksController.text.isEmpty) {
      showToast("Please enter remarks");
    }
    else {


     try {
        var token = await getSavedObject("token") ?? "";
        var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentEntry;
        Dio dio = Dio();
        var body = jsonEncode({
          "mode_of_payment" : "Cheque",
          "party": customerNames,
          "posting_date" : serverDate,
          "receivers_email_address": emailAddressController.text,
          "remarks": remarksController.text,
          "paid_amount": int.parse(paymentAmtController.text),
          "received_amount":int.parse(paymentAmtController.text) ,
          "source_exchange_rate": 1.0,
          "target_exchange_rate": 1.0,
          "take_a_snapshot_of_cheque" : "",
        });
        print(body);
        dio.options.headers["Authorization"] = "$token";
        var response = await dio.post(url,
            options: Options(headers: {
              HttpHeaders.contentTypeHeader: "application/json",
            }),
            data: body);
        print(response.data);
        if (response.statusCode == 200) {
          Get.back();
          showToast("Payment Added Successfully");
          Get.delete<PaymentController>();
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

   getEntry(String month) async  {
    if(month == "1") {
      var now = new DateTime.now();
      var formatter = new DateFormat('yyyy-MM-dd');
       toDate = formatter.format(now);

      var newDate = DateTime(now.year, now.month - 1, now.day);
       fromDate = formatter.format(newDate);
    }
    else if(month == "3") {
      var now = new DateTime.now();
      var formatter = new DateFormat('yyyy-MM-dd');
       toDate = formatter.format(now);

      var newDate = DateTime(now.year, now.month - 3, now.day);
       fromDate = formatter.format(newDate);
    }
    else if(month == "12") {
      var now = new DateTime.now();
      var formatter = new DateFormat('yyyy-MM-dd');
       toDate = formatter.format(now);

      var newDate = DateTime(now.year-1, now.month, now.day);
       fromDate = formatter.format(newDate);
    }


     try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewPaymentEntry;

      var body = {
        'filters': '{"from_date":"$fromDate","to_date":"$toDate","customer_name":"${customerNames}","limit":"15","start":"0"}'
      };
      print(body);

      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,queryParameters: body);
      print("Response Status Code :" + response.statusCode.toString());
      EntryModel paymentEntryModel = EntryModel.fromJson(response.data);
      if(response.statusCode == 200) {
        message = paymentEntryModel.message;
        update();

      }
      else {

      }
      return paymentEntryModel;

    }
    catch(error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    }

  }

  getCustomerDetails() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.customerPaymentDetails;

      var body = {
        'filters': '{"from_date":"$fromDate","to_date":"$toDate","customer_name":"${customerNames}","limit":"1500","start":"0"}'
      };

      print("Body : " + body.toString());

      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,queryParameters: body);
      CustomerModel.PaymentCustomerModel paymentCustomerModel = CustomerModel.PaymentCustomerModel.fromJson(response.data);
      if(response.statusCode == 200) {
        customerGroup = paymentCustomerModel.message[0].customerGroup!;
        territory = paymentCustomerModel.message[0].territory!;
        logs = paymentCustomerModel.message;
        if(paymentCustomerModel.message[0].image == null) {
          image = '';
        }
        else {
          image = ApiConfigs.BASE_URL.replaceAll("/api/", '') +
              paymentCustomerModel.message[0].image;
        }
        update();


      }


    }
    catch(error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    }
  }




}