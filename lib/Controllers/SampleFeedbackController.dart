

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Screens/Feedback/ReviewFeedback.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ViewCompetotorAnalysisModel.dart';

class SampleFeedbackController extends GetxController {
  RxBool isLoading = false.obs;

  TextEditingController asscociateNameController =  TextEditingController();
  TextEditingController sample_arranged_month =  TextEditingController();
  TextEditingController sample_name = TextEditingController();
  TextEditingController arranged_on =  TextEditingController();
  TextEditingController sample_send_on = TextEditingController();
  TextEditingController test_feedback = TextEditingController();
  TextEditingController if_no_enter_reason = TextEditingController();
  TextEditingController if_yes_enter_business_possibility = TextEditingController();
  TextEditingController next_expect_order = TextEditingController();
  TextEditingController remarks = TextEditingController();

  DateTime? sample_month;
  String arrangedDate = '';
  String sampleSendOn = '';
  String nextExpectOrder = '';
  bool review_status = false;
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getName();
  }
  Future<void> getName() async {
    var username = await getSavedObject("fullName");
    print(username);
    asscociateNameController.text = username.toString();
    update();
  }
  addClick() {
    // if (sample_arranged_month.text
    //     .trim()
    //     .isEmpty) {
    //   showToast("Please choose sample arranged month");
    // }
    // else
      if (sample_name.text
        .trim()
        .isEmpty) {
      showToast("Please enter your sample name");
    }
    else if (arranged_on.text
        .trim()
        .isEmpty) {
      showToast("Please choose arranged on");
    } else if (sample_send_on.text
        .trim()
        .isEmpty) {
      showToast("Please choose sample send on");
    }
    else if (test_feedback.text
        .trim()
        .isEmpty) {
      showToast("Please enter test feedback");
    }
    else if (if_no_enter_reason.text
        .trim()
        .isEmpty) {
      showToast("Please enter reason");
    }
    else if (if_yes_enter_business_possibility.text
        .trim()
        .isEmpty) {
      showToast("Please enter business possibility");
    }
    else if (next_expect_order.text
        .trim()
        .isEmpty) {
      showToast("Please choose next expect order");
    }
    else if (remarks.text
        .trim()
        .isEmpty) {
      showToast("Please enter remarks");
    }
    else {
      if(review_status){
        var body = {
          "associate_name":asscociateNameController.text.toString(),
          "sample_arranged_month":"${DateFormat("MMMM").format(sample_month!)}",
          "sample_name": sample_name.text.toString(),
          "arranged_on": arranged_on.text.toString(),
          "sample_send_on":sample_send_on.text.toString(),
          "test_feedback": test_feedback.text.toString(),
          "if_no_enter_reason":if_no_enter_reason.text.toString(),
          "if_yes_enter_business_possibility":if_yes_enter_business_possibility.text.toString(),
          "next_expect_order":next_expect_order.text.toString(),
          "remarks":remarks.text.toString()
        };
       Get.to(ReviewFeedback(body));
      }else {
        sampleFeedbackAdd();
      }
    }
  }

  sampleFeedbackAdd() async {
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
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.addSampleFeedback;
      Dio dio = Dio();

      var body = {
        "associate_name":asscociateNameController.text.toString(),
        "sample_arranged_month":"${DateFormat("MMMM").format(sample_month!)}",
        "sample_name": sample_name.text.toString(),
        "arranged_on": arrangedDate,
        "sample_send_on":sampleSendOn,
        "test_feedback": test_feedback.text.toString(),
        "if_no_enter_reason":if_no_enter_reason.text.toString(),
        "if_yes_enter_business_possibility":if_yes_enter_business_possibility.text.toString(),
        "next_expect_order":nextExpectOrder,
        "remarks":remarks.text.toString()
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        showToast("Sample feedback added successfully");
        Get.back();
        Get.back();
      }
    } catch (error) {
      Get.back();
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    }
    return null;
  }

}