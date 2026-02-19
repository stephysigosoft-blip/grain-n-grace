import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:get/state_manager.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/GstCategoryModel.dart';
import '../Model/TerritoryModel.dart';

import '../Model/ViewSecondaryCustomerModel.dart';
import '../Resource/colors.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';
import '../Model/FileModel.dart' as filemodel;
import '../Model/ViewPrimaryCustomerModel.dart';

class SecondaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController shopAddressController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController primaryAddressController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  RxBool isLoading = false.obs;
  List<String> routeData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Customer> customerIdAndName = [];
  List<String> customerGroupData = <String>[].obs;
  List<String> territoryData = <String>[].obs;
  List<String> gstCategoryData = [];
  String customer_group = '';
  String? customerGroup;
  String? gstCategory;
  String customer = "";
  String state = '';
  String primaryCustomer = "";
  List<int> imageBytes = [];

  // CroppedFile? croppedFile;

  // XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String distributor_name = '';
  String distributor_code = '';
  Customer? customers;
  Message1? data;
  String territory = '';
  String? territoryTosend;
  Message? data1;
  String image_url = '';
  String gstCategoryController = '';
  List<String> stateData = <String>[].obs;

  SecondaryCustomerController(this.data);

  //we can upload image from camera or from gallery based on parameter
  Future getImage(ImageSource media) async {
    var img = await picker.pickImage(source: media);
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

  Future<XFile> compressFile(XFile file) async {
    print('Compressing file...');
    final String targetPath = file.path.replaceFirst(
        file.path.split("/").last, "compressed_${file.path.split("/").last}");
    print('--------------------------------------------------------------');
    print('Target path: $targetPath');
    print('--------------------------------------------------------------');
    var result = await FlutterImageCompress.compressAndGetFile(
      file.path,
      targetPath,
      quality: 30,
      minWidth: 640,
      minHeight: 480,
      format: CompressFormat.jpeg,
    );
    if (result != null) {
      print('Compressed file name: ${result.path.split("/").last}');
      print('Compressed file size: ${await result.length()} bytes');
      return XFile(result.path);
    } else {
      throw Exception("Image compression failed");
    }
  }

  Future<XFile?> cropImage(XFile file) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: file.path,
      uiSettings: [
        AndroidUiSettings(
            toolbarTitle: 'Crop your image',
            toolbarColor: colorPrimary,
            cropFrameColor: colorPrimary,
            activeControlsWidgetColor: colorPrimary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9
            ]),
        IOSUiSettings(
          title: 'Crop your image',
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9
          ],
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
      print("The primaryAddress  is ${data?.primaryAddress}");
      nameController = TextEditingController(text: data?.endCustomer);
      shopAddressController = TextEditingController(text: data?.shopAddress);
      primaryAddressController =
          TextEditingController(text: data?.primaryAddress);
      mobileController = TextEditingController(text: data?.mobileNo);
      cityController = TextEditingController(text: data?.route);
      emailIdController = TextEditingController(text: data?.email);
      taxIdController = TextEditingController(text: data?.taxId);
    }
    getCustomerGroup();
    getDistributors("");
    getTerritoryData();
    getComapnyName();
    getRoute();
    getStates();
    getGstCategory();
  }

  createOrEditSecondaryCustomerSubmit() async {
    if (nameController.text.trim().isEmpty) {
      showToast("Please enter your full name");
    } else if (customerGroup == null) {
      showToast("Please select Customer Group");
    } else if (territoryTosend == null) {
      showToast("Please select Territory");
    } else if (primaryAddressController.text.trim().isEmpty) {
      showToast("Please enter Primary Customer Name");
    } else if (mobileController.text.trim().isEmpty) {
      showToast("Please enter Your Mobile Number");
    } else if (gstCategory == null) {
      showToast("Please select GST Category");
    } else {
      if (profilepic == null) {
        if (data == null) {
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

  Future<List<Customer>> getDistributors(String employee_Id) async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      Map<String, dynamic> queryParams = {
        "fields": jsonEncode(["customer_name", "name"]),
        "filters":
            employee_Id.isNotEmpty ? '{"sales_person":"$employee_Id"}' : '{}',
      };
      print(queryParams);
      final response = await dio.get(
        url,
        queryParameters: queryParams,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      print(response.data);
      if (response.data['message']['success'] == true) {
        List<dynamic> jsonData = response.data['message']['message'];
        customerList.clear();
        jsonData.map((e) {
          customerList.add(Customer(
              customerId: e['name'] ?? '',
              customerName:
                  e['customer_name'] ?? '')); // Safely access `customer_name`
        }).toList();
        customerIdAndName = customerList;
        customers = customerIdAndName.first;
        distributor_name = customerIdAndName.first.customerName;
        distributor_code = customerIdAndName.first.customerId;
        if (data != null) {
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
      } else if (response.data['message']['success'] == false) {
        print(response.data['message']['message']);
        isLoading(false);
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
    if (profilepic != null) {
      imageBytes = await profilepic!.readAsBytes();
    }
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
        "end_customer": nameController.text.trim(),
        "customer": primaryCustomer.trim(),
        "shop_address": primaryAddressController.text.trim(),
        "route": route.trim(),
        "territory": territoryTosend,
        "tax_id": taxIdController.text.trim(),
        "gst_category": gstCategory,
        "address_line_1": primaryAddressController.text.trim(),
        "address_line_2": shopAddressController.text.trim(),
        "city": cityController.text.trim(),
        "state": state.toString(),
        "email": emailIdController.text.trim(),
        "upload_photo": base64Encode(imageBytes), //base_64
        "mobile_no": mobileController.text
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

  Future<void> getCustomerGroup() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getCustomerGroup;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url, queryParameters: {
        "fields": '["name"]',
        "limit_page_length": "10000"
      });
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          customerGroupData.add(requests.data.elementAt(i).name);
        }
        print("The Customer Group Fetched ${data?.customerGroup}");
        if (data != null) {
          for (int i = 0; i < customerGroupData.length; i++) {
            if (data?.customerGroup != null &&
                data?.customerGroup == customerGroupData[i]) {
              customerGroup = customerGroupData[i];
              update();
            }
          }
        }
        if (data?.customerGroup == null) {
          customerGroup = '';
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

  Future<void> getTerritoryData() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getTerritory;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url, queryParameters: {
        "fields": '["name"]',
        "limit_page_length": "10000"
      });
      DropDownModel requests = DropDownModel.fromJson(response.data);
      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          territoryData.add(requests.data.elementAt(i).name);
        }
        print("The Terittory Data Fetched ${data?.territory}");
        if (data != null) {
          for (int i = 0; i < territoryData.length; i++) {
            if (data?.territory != null &&
                data?.territory == territoryData[i]) {
              territory = territoryData[i];
              update();
            }
          }
        }
        if (data?.territory == null) {
          territory = '';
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

  Future<void> getGstCategory() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getGstCategory;
      log(url);
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(token);
      print(url);
      Response response = await dio.get(url);
      GstCategoryModel requests = GstCategoryModel.fromJson(response.data);
      if (response.statusCode == 200) {
        for (int i = 0; i < requests.message.length; i++) {
          gstCategoryData.add(requests.message.elementAt(i));
        }
        print("The gstCategory Fetched is ${data?.gstCategory}");
        if (data != null) {
          for (int i = 0; i < gstCategoryData.length; i++) {
            if (data?.gstCategory != null &&
                data?.gstCategory == gstCategoryData[i]) {
              gstCategory = gstCategoryData[i];
              update();
            }
          }
        }
        if (data?.gstCategory == null) {
          gstCategory = '';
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

  Future<void> getComapnyName() async {
    var comapnyname = await getSavedObject("companyname");
    print(comapnyname);
    companyNameController.text = comapnyname.toString();
    update();
  }

  void getStates() {
    stateData = [
      'Andaman and Nicobar Islands',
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
    print("The state fetched is ${data?.state}");
    for (int i = 0; i < stateData.length; i++) {
      if (data?.state != null && data?.state == stateData[i]) {
        state = stateData[i];
        update();
      }
    }
  }
}
