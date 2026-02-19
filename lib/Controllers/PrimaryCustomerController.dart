import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import 'package:grain_n_grace/Model/GstCategoryModel.dart';
import 'package:image_cropper/image_cropper.dart';

import 'package:image_picker/image_picker.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/FileModel.dart' as filemodel;
import '../Model/TerritoryModel.dart';

import '../Model/ViewPrimaryCustomerModel.dart';
import '../Resource/colors.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  // TextEditingController gstCategoryController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController deliveryController = TextEditingController();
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
  List<String> gstCategoryData = <String>[].obs;
  // CroppedFile? croppedFile;

  // XFile? image;
  File? profilepic = null;
  final ImagePicker picker = ImagePicker();
  String route = '';
  String customer_group = '';
  String distibutor_name = '';
  String territory = '';
  String state = '';
  String image_url = '';
  String gstCategoryController = '';
  Message? data;

  PrimaryCustomerController(this.data);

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
    super.onInit();
    if (data != null) {
      nameController = TextEditingController(text: data?.customerName);
      taxIdController = TextEditingController(text: data?.taxId);
      // gstCategoryController = TextEditingController(text: data?.gstCategory);
      addressController1 = TextEditingController(text: data?.address_line1);
      addressController2 = TextEditingController(text: data?.address_line2);
      city = TextEditingController(text: data?.city);
      mobileController = TextEditingController(text: data?.mobileNo);
      emailIdController = TextEditingController(text: data?.emailId);
    }
    getComapnyName();
    getTerritoryData();
    getGstCategory();
    getCustomerGroup();
    getRoute();
    getStates();
  }

  createOrEditPrimaryCustomerSubmit() async {
    if (nameController.text.trim().isEmpty) {
      showToast("Please enter your full name");
    } else if (customer_group == '') {
      showToast("Please enter your primary customer group");
    } else if (territory == '') {
      showToast("Please enter your territory");
    }
    // else  if (taxIdController.text.trim().isEmpty) {
    //   showToast("Please enter your tax id");
    else if (gstCategoryController == '') {
      showToast("Please enter your gst category");
    } else if (addressController1.text.trim().isEmpty) {
      showToast("Please enter your  address line 1");
    } else if (addressController2.text.trim().isEmpty) {
      showToast("Please enter your  address line 2");
    } else if (city.text.trim().isEmpty) {
      showToast("Please enter your  city");
    } else if (state == '') {
      showToast("Please enter your  state/province");
    } else if (mobileController.text.trim().isEmpty) {
      showToast("Please enter your mobile number");
    } else if (emailIdController.text.length == 0) {
      if (route == '') {
        showToast("Please enter your route");
      } else {
        if (profilepic == null) {
          if (data == null) {
            //from new primary customer
            createPrimaryCustomerAPI();
          } else {
            image_url = data!.image.toString(); //to get already added image url
            //edit customer
            editPrimaryCustomerAPI();
          }
        } else {
          fileUpload();
        }
      }
    } else {
      if (!RegExp(
              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
          .hasMatch(emailIdController.text.trim().toString())) {
        showToast("Please enter valid email id");
      } else if (route == '') {
        showToast("Please enter your route");
      } else {
        if (profilepic == null) {
          if (data == null) {
            //from new primary customer
            createPrimaryCustomerAPI();
          } else {
            //edit customer
            image_url = data!.image.toString(); //to get already added image url
            editPrimaryCustomerAPI();
          }
        } else {
          fileUpload();
        }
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
          createPrimaryCustomerAPI();
        } else {
          //edit customer
          editPrimaryCustomerAPI();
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
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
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
            if (data?.gstCategory != null &&
                data?.gstCategory == gstCategoryData[i]) {
              gstCategoryController = gstCategoryData[i];
              update();
            }
          }
        }
        if (data?.gstCategory == null) {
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

  Future<void> getRoute() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getRoute;
      print(url);
      log(url);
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
        "gst_category": gstCategoryController.trim().toString(),
        "address_line1": addressController1.text.trim().toString(),
        "address_line2": addressController2.text.trim().toString(),
        "city": city.text.trim().toString(),
        "state": state.toString(),
        // "gstin":"",
        "email_id": emailIdController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "upload_photo": image_url.toString(),
        "country": "India"
      };
      print(body);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createPrimaryCustomer;
      print(url);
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
        customer_group = '';
        territory = '';
        gstCategoryController = '';
        taxIdController.clear();
        addressController1.clear();
        addressController2.clear();
        city.clear();
        state = '';
        mobileController.clear();
        emailIdController.clear();
        route = '';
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

  Future<void> getComapnyName() async {
    var comapnyname = await getSavedObject("companyname");
    print(comapnyname);
    companyNameController.text = comapnyname.toString();
    print("Printing the data from backend ${data?.address_line1}");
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
        "name": data?.name,
        "customer_name": nameController.text.trim().toString(),
        "customer_group": customer_group.toString(),
        "territory": territory.toString(),
        "tax_id": taxIdController.text.trim().toString(),
        "gst_category": gstCategoryController.trim().toString(),
        "address_line1": addressController1.text.trim().toString(),
        "address_line2": addressController2.text.trim().toString(),
        "city": city.text.toString(),
        "state": state.toString(),
        // "gstin":"",
        "email_id": emailIdController.text.trim().toString(),
        "mobile_no": mobileController.text.trim().toString(),
        "route": route.toString(),
        "upload_photo": image_url.toString(),
        "country": "India"
      };
      print("edit data: " + body.toString());
      var token = await getSavedObject("token") ?? "";
      // var url = ApiConfigs.BASE_URL + ApiEndPoints.editPrimaryCustomers+"/"+data?.name;
      var url = ApiConfigs.BASE_URL + ApiEndPoints.editPrimaryCustomers;
      print(url);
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
        customer_group = '';
        territory = '';
        gstCategoryController = '';
        taxIdController.clear();
        addressController1.clear();
        addressController2.clear();
        city.clear();
        state = '';
        mobileController.clear();
        emailIdController.clear();
        route = '';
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
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    }
    return null;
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

    if (data != null) {
      //from edit page
      state =
          stateData.firstWhereOrNull((element) => element == data?.state) ?? "";
      // for (int i = 0; i < stateData.length; i++) {
      //   if (data?.state != null && data?.state == stateData[i]) {
      //     state = stateData[i];
      //     update();
      //   }
      // }
      print(state);
    }
    // if (data?.route == null) {
    //   state = '';
    // }
    update();
  }
}
