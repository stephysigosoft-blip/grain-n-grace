import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import 'package:grain_n_grace/Model/NewSalesOrderModel.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/CreatePrimaryCustomerModel.dart';
import '../Model/TerritoryModel.dart';

import '../Resource/colors.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController gstCategoryController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  RxBool isLoading = false.obs;
  List<String> territoryData = <String>[].obs;
  List<String> customerGroupData = <String>[].obs;
  List<String> routeData = <String>[].obs;
  CroppedFile? croppedFile;

  XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String territory = '';
  String customer_group = '';

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media) async {
    var img = await picker.pickImage(source: media);
      // image = img;
      profilepic = File(img!.path);
      update();
  }
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getTerritoryData();
    getCustomerGroup();
    getRoute();
  }

  createPrimaryCustomerSubmit() async {
    if (nameController.text.trim().isEmpty) {
    showToast("Please enter your full name");
    }
    else  if (customer_group=='') {
      showToast("Please enter your primary customer group");
    }else  if (territory=='') {
      showToast("Please enter your territory");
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
    else if (emailIdController.text.length==0){
      if (route=='') {
      showToast("Please enter your route");
    }
    else{
      createPrimaryCustomerAPI();
    }
    }else {
      if (!RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
          .hasMatch(emailIdController.text.trim().toString())) {
        showToast("Please enter valid email id");
      }else if (route=='') {
        showToast("Please enter your route");
      }
      else{
        createPrimaryCustomerAPI();
      }
    }

  }


  Future<void> getTerritoryData() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getTerritory;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url,queryParameters:{"fields": '["name"]'});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for(int i=0;i<requests.data.length;i++) {
          territoryData.add(requests.data.elementAt(i).name);
        }
        isLoading(false);
        update();
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
    }
  }

  Future<void> getCustomerGroup() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getCustomerGroup;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url,queryParameters:{"fields": '["name"]'});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for(int i=0;i<requests.data.length;i++) {
          customerGroupData.add(requests.data.elementAt(i).name);
        }
        isLoading(false);
        update();
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
    }
  }

  Future<void> getRoute() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getRoute;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url,queryParameters:{"fields": '["name"]'});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for(int i=0;i<requests.data.length;i++) {
          routeData.add(requests.data.elementAt(i).name);
        }
        isLoading(false);
        update();
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
    }
  }
  createPrimaryCustomerAPI() async {
    try {

      var body = {
        "customer_name":nameController.text.trim().toString(),
        "customer_group":customer_group.toString(),
        "territory":territory.toString(),
        "tax_id":taxIdController.text.trim().toString(),
        "gst_category": gstCategoryController.text.trim().toString(),
        "primary_address":addressController.text.trim().toString(),
        "email_id":emailIdController.text.trim().toString(),
        "mobile_no":mobileController.text.trim().toString(),
        "route": route.toString(),
        "upload_photo": profilepic?.path.toString()
        };
      // print("Ji"+body.toString());
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createPrimaryCustomer;

      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: body,
      );
      CreatePrimaryCustomerModel requests = CreatePrimaryCustomerModel.fromJson(response.data);

      log("data "+response.toString());
      if (response.statusCode == 200) {
        nameController.clear();
        gstCategoryController.clear();
        taxIdController.clear();
        addressController.clear();

        showToast("Primary customer added successfully");
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exc_type']+" "+e.response?.data['exception']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  dropDownOnSave(String? value) {
    value = "";
  }

  Future<XFile?> openCamera() async {
    final imgPicker = ImagePicker();
    final XFile? image =
    await imgPicker.pickImage(source: ImageSource.camera, imageQuality: 50);
    if (image != null) {
      croppedFile = await ImageCropper().cropImage(
        sourcePath: image.path,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Image crop',
              toolbarColor: colorPrimary,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
        ],
      );
      if (croppedFile != null) {
        update();
        return XFile(croppedFile!.path);
      }
    }
    update();
    return null;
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
