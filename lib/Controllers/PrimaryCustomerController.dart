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
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController addressController1 = TextEditingController();
  TextEditingController addressController2 = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController gstin = TextEditingController();
  RxBool isLoading = false.obs;
  List<String> territoryData = <String>[].obs;
  List<String> customerGroupData = <String>[].obs;
  List<String> routeData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Message> customerList = <Message>[].obs;
  List<String> stateData = <String>[].obs;
  // CroppedFile? croppedFile;

  // XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String territory = '';
  String customer_group = '';
  String distibutor_name = '';
  String state = '';

  Message? data;

  PrimaryCustomerController(this.data);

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
    if (data != null) {
      nameController = TextEditingController(text: data?.customerName);
      taxIdController = TextEditingController(text: data?.taxId);
      gstCategoryController = TextEditingController(text: data?.gstCategory);
      addressController1 =
          TextEditingController(text: data?.customerPrimaryAddress);
      addressController2 =
          TextEditingController(text: data?.customerPrimaryAddress);
      city =
          TextEditingController(text: data?.customerPrimaryAddress);
      mobileController = TextEditingController(text: data?.mobileNo);
      emailIdController = TextEditingController(text: data?.emailId);
    }
    getComapnyName();
    getTerritoryData();
    getCustomerGroup();
    getRoute();
    getStates();
  }

  createPrimaryCustomerSubmit() async {
    if (nameController.text.trim().isEmpty) {
      showToast("Please enter your full name");
    } else if (customer_group == Strings.customer_group) {
      showToast("Please enter your primary customer group");
    } else if (territory == Strings.territory) {
      showToast("Please enter your territory");
    }
    // else  if (taxIdController.text.trim().isEmpty) {
    //   showToast("Please enter your tax id");
    else  if (gstCategoryController.text.trim().isEmpty) {
      showToast("Please enter your gst category");
    }
    else if (addressController1.text.trim().isEmpty) {
      showToast("Please enter your  address line 1");
    }
    else if (addressController2.text.trim().isEmpty) {
      showToast("Please enter your  address line 2");
    }
    else if (city.text.trim().isEmpty) {
      showToast("Please enter your  city");
    }  else if (state==Strings.stateorprovince) {
      showToast("Please enter your  state/province");
    } else if (mobileController.text.trim().isEmpty) {
      showToast("Please enter your mobile number");
    } else if (emailIdController.text.length == 0) {
      if (route == Strings.route) {
        showToast("Please enter your route");
      } else {
        if (data == null) {
          //from new primary customer
          createPrimaryCustomerAPI();
        } else {
          //edit customer
          editPrimaryCustomerAPI();
        }
      }
    } else {
      if (!RegExp(
              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
          .hasMatch(emailIdController.text.trim().toString())) {
        showToast("Please enter valid email id");
      } else if (route == Strings.route) {
        showToast("Please enter your route");
      } else {
        if (data == null) {
          //from new primary customer
          createPrimaryCustomerAPI();
        } else {
          //edit customer
          editPrimaryCustomerAPI();
        }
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
      Response response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          territoryData.add(requests.data.elementAt(i).name);
        }
        if (data != null) {
          //from edit page
          for (int i = 0; i < territoryData.length; i++) {
            if (data?.territory != null &&
                data?.territory == territoryData[i]) {
              territory = territoryData[i];
              update();
            }
          }
        }
        if (data?.territory == null) {
          territory = Strings.territory;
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
      Response response =
          await dio.get(url, queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          customerGroupData.add(requests.data.elementAt(i).name);
        }
        if (data != null) {
          //from edit page
          for (int i = 0; i < customerGroupData.length; i++) {
            if (data?.customerGroup != null &&
                data?.customerGroup == customerGroupData[i]) {
              customer_group = customerGroupData[i];
              update();
            }
          }
        }

        if (data?.customerGroup == null) {
          customer_group = Strings.customer_group;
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
      Response response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          routeData.add(requests.data.elementAt(i).name);
        }

        if (data != null) {
          //from edit page
          for (int i = 0; i < routeData.length; i++) {
            if (data?.route != null && data?.route == routeData[i]) {
              route = routeData[i];
              update();
            }
          }
        }
        if (data?.route == null) {
          route = Strings.route;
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
      var body = {
        "customer_name": nameController.text.trim().toString(),
        "customer_group": customer_group.toString(),
        "territory": territory.toString(),
        "tax_id": taxIdController.text.trim().toString(),
        "gst_category": gstCategoryController.text.trim().toString(),
        "address_line1": addressController1.text.trim().toString(),
        "address_line2": addressController2.text.trim().toString(),
        "city": city.text.trim().toString(),
        "state": state.toString(),
        "gstin":gstin.text.trim().toString(),
        "email_id": emailIdController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "upload_photo": profilepic?.path.toString(),
        "country":"India"
      };
       print(body);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createPrimaryCustomer;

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

      log("data " + response.toString());
      if (response.statusCode == 200) {
        nameController.clear();
        customer_group = Strings.customer_group;
        territory = Strings.territory;
        gstCategoryController.clear();
        taxIdController.clear();
        addressController1.clear();
        addressController2.clear();
        city.clear();
        state = Strings.stateorprovince;
        mobileController.clear();
        emailIdController.clear();
        route = Strings.route;
        profilepic = null;
        isLoading(false);
        showToast("Primary customer added successfully");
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
          showToast(e.response?.data['exc_type'] +
              " " +
              e.response?.data['exception']);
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
    print(comapnyname);
    companyNameController.text = comapnyname.toString();
    update();
  }

  editPrimaryCustomerAPI() async {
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
      var body = {
        "customer_name": nameController.text.trim().toString(),
        "customer_group": customer_group.toString(),
        "territory": territory.toString(),
        "tax_id": taxIdController.text.trim().toString(),
        "gst_category": gstCategoryController.text.trim().toString(),
        "address_line1": addressController1.text.trim().toString(),
        "address_line2": addressController2.text.trim().toString(),
        "city": city,
        "state": state,
        "gstin":gstin,
        "email_id": emailIdController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "upload_photo": profilepic?.path.toString()
      };

      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.editPrimaryCustomers;

      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.put(
        url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: body,
      );
      // CreatePrimaryCustomerModel requests =
      //     CreatePrimaryCustomerModel.fromJson(response.data);

      log("data " + response.toString());
      if (response.statusCode == 200) {
        nameController.clear();
        customer_group = Strings.customer_group;
        territory = Strings.territory;
        gstCategoryController.clear();
        taxIdController.clear();
        addressController1.clear();
        addressController2.clear();
        city.clear();
        state = Strings.stateorprovince;
        mobileController.clear();
        emailIdController.clear();
        route = Strings.route;
        profilepic = null;
        isLoading(false);
        showToast("Primary customer data updated successfully");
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
          showToast(e.response?.data['exc_type'] +
              " " +
              e.response?.data['exception']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  void getStates() {
    stateData = [
      'Andaman and Nicobar Islands'
      'Andhra Pradesh',
      'Arunachal Pradesh',
      'Assam',
      'Bihar',
      'Chandigarh',
      'Chhattisgarh',
      'Dadra and Nagar Haveli and Daman and Diu',
      'Delhi',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Jammu and Kashmir',
      'Jharkhand',
      'Karnataka',
      'Kerala',
      'Ladakh',
      'Lakshadweep Islands',
      'Madhya Pradesh',
      'Maharashtra',
      'Manipur',
      'Meghalaya',
      'Mizoram',
      'Nagaland',
      'Odisha',
      'Other Territory',
      'Pondicherry',
      'Punjab',
      'Rajasthan',
      'Sikkim',
      'Tamil Nadu',
      'Telangana',
      'Tripura',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal'
    ];

    if (data != null) {
      //from edit page
      for (int i = 0; i < stateData.length; i++) {
        if (data?.state != null && data?.state == stateData[i]) {
          state = stateData[i];
          update();
        }
      }
    }
    if (data?.route == null) {
      state = Strings.stateorprovince;
    }
    update();
  }
}
