import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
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

import '../Model/ViewSecondaryCustomerModel.dart';
import '../Resource/Strings.dart';
import '../Resource/colors.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';
import '../Model/FileModel.dart' as filemodel;

class SecondaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController shopAddressController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  RxBool isLoading = false.obs;
  List<String> routeData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Customer> customerIdAndName = [];
  String customer = "";
  // CroppedFile? croppedFile;

  // XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String distributor_name = '';
  String distributor_code = '';
  // String distibutor_name = '';
  Customer? customers;
  Message? data;
  String image_url = '';
  SecondaryCustomerController(this.data);

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media) async {
    var img = await picker.pickImage(source: media);
    // image = img;
    print('image sise:${await File(img!.path).length()}');
    XFile? file = await cropImage(img).then((XFile? value) async {
      if (value != null) {
        print('compress');
        return await compressFile(value);
      }
      return value;
    });
    if (file != null) {
      profilepic = File(file.path);
    }
    update();
  }

// 1. compress file and get Uint8List
  Future<XFile> compressFile(XFile file) async {
    print('name');
    print('--------------------------------------------------------------');
    print(file.path.replaceFirst(file.path.split("/").last, "") +
        "compessed_${file.path.split("/").last}");
    print('--------------------------------------------------------------');
    var result = await FlutterImageCompress.compressAndGetFile(
      file.path,
      file.path.replaceFirst(file.path.split("/").last, "") +
          "compessed_${file.path.split("/").last}",
      quality: 60,
    );
    print(result!.path.split("/").last);
    print('compress file size:${await result.length()}');
    return result;
  }

  Future<XFile?> cropImage(XFile file) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: file.path,
      aspectRatioPresets: [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.ratio3x2,
        CropAspectRatioPreset.original,
        CropAspectRatioPreset.ratio4x3,
        CropAspectRatioPreset.ratio16x9
      ],
      uiSettings: [
        AndroidUiSettings(
            toolbarTitle: 'Crop your image',
            toolbarColor: colorPrimary,
            cropFrameColor: colorPrimary,
            activeControlsWidgetColor: colorPrimary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false),
        IOSUiSettings(
          title: 'Crop your image',
        ),
        WebUiSettings(
          context: Get.context!,
        ),
      ],
    );
    if (croppedFile != null) {
      print('croped image sise:${await File(croppedFile.path).length()}');
      return XFile(croppedFile.path);
    }
    return null;
  }

  void onInit() {
    // TODO: implement onInit
    super.onInit();
    if (data != null) {
      nameController = TextEditingController(text: data?.endCustomer);
      shopAddressController = TextEditingController(text: data?.shopAddress);
      mobileController = TextEditingController(text: data?.mobileNo);
    }
    getDistributors();
    getRoute();
  }

  createOrEditSecondaryCustomerSubmit() async {
    if (distributor_name == '') {
      showToast("Please enter your distributor name");
    } else if (nameController.text.trim().isEmpty) {
      showToast("Please enter your full name");
    } else if (shopAddressController.text.trim().isEmpty) {
      showToast("Please enter shop address");
    } else if (mobileController.text.trim().isEmpty) {
      showToast("Please enter your mobile number");
    } else if (route == '') {
      showToast("Please enter your route");
    } else {
      if (profilepic == null) {
        if (data == null) {
          //from new primary customer
          createSecondaryCustomerAPI();
        } else {
          image_url =
              data!.uploadPhoto.toString(); //to get already added image url
          //edit customer
          editSecondaryCustomerAPI();
        }
      } else {
        fileUpload();
      }
    }
  }

  Future<void> fileUpload() async {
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
      var url = ApiConfigs.BASE_URL + ApiEndPoints.uploadFile;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);

      String fileName = profilepic!.path.split('/').last.toString();
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(profilepic!.path.toString(),
            filename: fileName),
      });

      Response response = await dio.post(
        url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: formData,
      );
      // print(response.toString());
      if (response.statusCode == 200) {
        filemodel.FileModel requests =
            filemodel.FileModel.fromJson(response.data);
        image_url = requests.message.fileUrl.toString();
        print(image_url.toString());
        Get.back();
        if (data == null) {
          //from new primary customer
          createSecondaryCustomerAPI();
        } else {
          //edit customer
          editSecondaryCustomerAPI();
        }
        isLoading(false);
        update();
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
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
      throw Exception(error);
    }
  }

  Future<List<Customer>> getDistributors() async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","customer_name"]',
        "limit_page_length": "10000"
      });
      print(response.data);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData
            .map((e) => customerList.add(Customer(
                customerId: e['name'], customerName: e['customer_name'])))
            .toList();
        customerIdAndName = customerList;
        customers = customerIdAndName.first;
        distributor_name = customerIdAndName.first.customerName;
        distributor_code = customerIdAndName.first.customerId;
        // distributorsData = customerList;
        if (data != null) {
          //from edit page
          for (int i = 0; i < customerList.length; i++) {
            if (data?.customer != null &&
                data?.customer == customerList[i].customerName) {
              distributor_name = customerList[i].customerName;
              customers = customerList[i];
              update();
            }
          }
        }
        if (data?.customer == null) {
          distributor_name = '';
        }
        isLoading(false);
        update();
      }
      return customerList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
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
          route = '';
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

  createSecondaryCustomerAPI() async {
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
        "customer": distributor_code.toString(),
        "end_customer": nameController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "shop_address": shopAddressController.text.trim().toString(),
        "upload_photo": image_url.toString(),
      };
      print(body);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createSecondaryCustomer;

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
        distributor_name = '';
        distributor_code = '';
        nameController.clear();
        mobileController.clear();
        route = '';
        profilepic = null;
        isLoading(false);
        showToast("Secondary customer added successfully");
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
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  dropDownOnSave(String? value) {
    value = "";
  }

  editSecondaryCustomerAPI() async {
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
        "customer": distributor_code.toString(),
        "end_customer": nameController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "shop_address": shopAddressController.text.trim().toString(),
        "upload_photo": image_url.toString(),
      };

      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL +
          ApiEndPoints.editSecondaryCustomers +
          "/" +
          data!.end_customer_id.toString();
      print(body);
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
      // CreatePrimaryCustomerModel.fromJson(response.data);

      log("data " + response.toString());
      if (response.statusCode == 200) {
        nameController.clear();
        mobileController.clear();
        route = '';
        distributor_name = '';
        distributor_code = '';
        profilepic = null;
        isLoading(false);
        showToast("Secondary customer data updated successfully");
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
}
