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
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';

import '../Model/ViewPrimaryCustomerModel.dart';
import '../Resource/Strings.dart';
import '../Resource/colors.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController gstCategoryController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  RxBool isLoading = false.obs;
  List<String> territoryData = <String>[].obs;
  List<String> customerGroupData = <String>[].obs;
  List<String> routeData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Message> customerList = <Message>[].obs;
  // CroppedFile? croppedFile;

  // XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String territory = '';
  String customer_group = '';
  String distibutor_name = '';

  var is_from;

  PrimaryCustomerController (this.is_from);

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

    if(is_from =="create_customer"){
      getComapnyName();
      getTerritoryData();
      getCustomerGroup();
      getRoute();
    }else{
      getDistributors();
      // viewPrimaryCustomers();
    }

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
        if(is_from =="view_customer"){
          territory = territoryData.first;
          update();
          viewPrimaryCustomers();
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

  Future<void> getDistributors() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url,queryParameters:{"fields": '["customer_name"]'});
      DistributorModel requests = DistributorModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for(int i=0;i<requests.data.length;i++) {
          distributorsData.add(requests.data.elementAt(i).customerName);
        }
        distibutor_name = distributorsData.first;
        getTerritoryData();
        // isLoading(false);
        // update();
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
      isLoading(true);
      update();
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
        customer_group = Strings.customer_group;
        territory = Strings.territory;
        gstCategoryController.clear();
        taxIdController.clear();
        addressController.clear();
        mobileController.clear();
        emailIdController.clear();
        route = Strings.route;
        profilepic = null;
        isLoading(false);
        showToast("Primary customer added successfully");
        Get.back();
      }
    } catch (error) {
      isLoading(false);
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


  Future<void> getComapnyName() async {
    var comapnyname = await getSavedObject("companyname");
    companyNameController.text = comapnyname.toString();
    update();
  }

  viewPrimaryCustomers() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      print(distibutor_name+" "+territory);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewPrimaryCustomer;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer_name": "$distibutor_name","territory": "$territory"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        ViewPrimaryCustomerModel requests = ViewPrimaryCustomerModel.fromJson(response.data);
        customerList = requests.message;
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view customer:${e.response!.data}');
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

  editPrimaryCustomerAPI() async {

    try {
      isLoading(true);
      update();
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

      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.editPrimaryCustomers;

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
        customer_group = Strings.customer_group;
        territory = Strings.territory;
        gstCategoryController.clear();
        taxIdController.clear();
        addressController.clear();
        mobileController.clear();
        emailIdController.clear();
        route = Strings.route;
        profilepic = null;
        isLoading(false);
        showToast("Primary customer data updated successfully");
        Get.back();
      }
    } catch (error) {
      isLoading(false);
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
}
