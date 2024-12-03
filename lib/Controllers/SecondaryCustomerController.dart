
import 'dart:developer';
import 'dart:io';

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
  RxBool isLoading = false.obs;
  List<String> routeData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Customer> customerIdAndName = [];
  List<String> customerGroupData = <String>[].obs;
  List<String> territoryData = <String>[].obs;
  List<String> gstCategoryData = <String>[].obs;
  String customer_group = '';
  String? customerGroup;
  String? gstCategory;
  String customer = "";
  String state = '';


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
  Message?data1;
  String image_url = '';
  String gstCategoryController = '';
  List<String> stateData = <String>[].obs;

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
    print(file.path.replaceFirst(file.path
        .split("/")
        .last, "") +
        "compessed_${file.path
            .split("/")
            .last}");
    print('--------------------------------------------------------------');
    var result = await FlutterImageCompress.compressAndGetFile(
      file.path,
      file.path.replaceFirst(file.path
          .split("/")
          .last, "") +
          "compessed_${file.path
              .split("/")
              .last}",
      quality: 60,
    );
    print(result!
        .path
        .split("/")
        .last);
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
    getCustomerGroup();
    getDistributors();
    getGstCategory();
    getTerritoryData();
    getComapnyName();
    getRoute();
    getStates();
  }

  createOrEditSecondaryCustomerSubmit() async {
    if (nameController.text
        .trim()
        .isEmpty) {
      showToast("Please enter your full name");
    } else if (customerGroup == null) {
      showToast("Please select Customer Group");
    } else if (territoryTosend == null) {
      showToast("Please select Territory");
    } else if (primaryAddressController.text
        .trim()
        .isEmpty) {
      showToast("Please enter Primary Customer Name");
    } else if (mobileController.text
        .trim()
        .isEmpty) {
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

      String fileName = profilepic!
          .path
          .split('/')
          .last
          .toString();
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
            .map((e) =>
            customerList.add(Customer(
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
          routeData.add(requests.data
              .elementAt(i)
              .name);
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
        "customer_name": nameController.text,
        "customer_type": "Individual",
        "salutation": "Mr",
        "gender": "Male",
        "secondary_customer": 1,
        "customer_group": customerGroup,
        "territory": territoryTosend,
        "primary_address": primaryAddressController.text,
        "email_id": emailIdController.text,
        "mobile_no": mobileController.text,
        "upload_photo": null,
        "tax_category": gstCategory,
        "tax_id": taxIdController.text,
        "default_price_list": "Standard Selling USD",
        "default_bank_account": "GFI 175705500177 - ICICI Bank",
        "default_currency": "INR",
        "accounts": [
          {
            "company": "${companyNameController.text} Group",
            "account": "Debtors (INR) - GNG"
          }
        ]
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
          customerGroupData.add(requests.data
              .elementAt(i)
              .name);
        }
        if (data != null) {
          //from edit page
          for (int i = 0; i < customerGroupData.length; i++) {
            if (data1?.customerGroup != null &&
                data1?.customerGroup == customerGroupData[i]) {
              customer_group = customerGroupData[i];
              update();
            }
          }
        }

        if (data1?.customerGroup == null) {
          customer_group = '';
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
          territoryData.add(requests.data
              .elementAt(i)
              .name);
        }
        if (data != null) {
          //from edit page
          for (int i = 0; i < territoryData.length; i++) {
            if (data1?.territory != null &&
                data1?.territory == territoryData[i]) {
              territory = territoryData[i];
              update();
            }
          }
        }
        if (data1?.territory == null) {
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
        if (data != null) {
          //from edit page
          for (int i = 0; i < gstCategoryData.length; i++) {
            if (data1?.gstCategory != null &&
                data1?.gstCategory == gstCategoryData[i]) {
              gstCategoryController = gstCategoryData[i];
              update();
            }
          }
        }
        if (data1?.gstCategory == null) {
          gstCategoryController = '';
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
  }
}
