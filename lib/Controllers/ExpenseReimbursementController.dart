import 'dart:convert';
import 'dart:developer';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Model/EditExpenseModel.dart';
import 'package:grain_n_grace/Model/GetExpenseReimbursementModel.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Utils/GeneralDateFormat.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ExpenseReimbursementController extends GetxController {
  RxBool isLoading = false.obs;
  List<Message> expenseList = <Message>[].obs;

  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  double? Value;
  RxBool isLoading1 = false.obs;
  List<String> dropdownItems = [];
  List<GetExpenseClaim> editExpenseItems = [];

  String from_date = '';
  String to_date = '';
  String customer = "";
  bool checkValue = false;

  String route = '';
  String mode = '';
  String distributor_name = '';
  String distributor_code = '';
  String employee_code = '';
  List<String> routeList = [];
  List<Customer> distributorList = [];
  List<Modes> modesList = [];
  List<ClaimTypes> claimTypeList = [];
  Customer? customers;
  Modes? modes;
  DateTime? month;
  String? formatteddateToSend;
  List<Customer> employeeList = [];

  TextEditingController fromPlacenameController = TextEditingController();
  TextEditingController toPlacenameController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController daController = TextEditingController();
  TextEditingController mobilebillController = TextEditingController();
  TextEditingController internetXeroxController = TextEditingController();
  TextEditingController couriersOtherController = TextEditingController();
  TextEditingController valueController = TextEditingController();

  File? attachment = null;
  List<File?> attachmentslist = [];
  String? formattedDate;
  List<String> expenseTypeList = [];
  final ImagePicker picker = ImagePicker();
  List<Map<String, dynamic>> expenses = [];
  List<Map<String, dynamic>> expensesToSend = [];

  void onInit() {
    dateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    claimTypeList.clear();
    dropdownItems.clear();
    expensesToSend.clear();
    expenseTypeList.clear();
    attachmentslist.clear();
    super.onInit();
  }

  Future<void> getImage(ImageSource media, int index) async {
    final XFile? img = await picker.pickImage(source: media);
    if (img != null) {
      print('image size: ${await File(img.path).length()}');
      final XFile? croppedFile = await cropImage(img);
      final XFile? compressedFile =
          croppedFile != null ? await compressFile(croppedFile) : croppedFile;
      if (compressedFile != null) {
        if (attachmentslist.length <= index) {
          attachmentslist.length = index + 1;
        }
        final File finalImage = File(compressedFile.path);
        if (attachmentslist[index]?.path != finalImage.path) {
          attachmentslist[index] = finalImage;
        }
      }
    } else {
      if (attachmentslist.length > index) {
        attachmentslist[index] = null;
      }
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

  CreateExpense() async {
    expenses.clear();

    if (dateController.text.isEmpty) {
      showToast("Date Must Not Be Empty");
    } else if (fromPlacenameController.text.isEmpty) {
      showToast("From Place Must Not Be Empty");
    } else if (kilometerController.text.isEmpty) {
      showToast("Please Enter The Kilometer");
    } else if (toPlacenameController.text.toString().isEmpty) {
      showToast("Please enter to place");
    } else if (fareController.text.toString().isEmpty) {
      showToast("Please enter fare");
    } else if (expensesToSend.isEmpty) {
      showToast("Add An Expense ");
    } else {
      createExpense(expensesToSend);
    }
  }

  Submit() async {
    if (month == null) {
      showToast("Please choose month");
    }
    // else if (to_date =='') {
    //   showToast("Please choose to date");
    // }
    else {
      viewExpense();
    }
  }

  void addingExpenseTypes() {
    for (var i = 0; i < claimTypeList.length; i++) {
      expenseTypeList.add(claimTypeList[i].expense_type);
    }
  }

  createExpense(List<Map<String, dynamic>> expensesDataList) async {
    var token = await getSavedObject("token") ?? "";
    var url = ApiConfigs.BASE_URL + ApiEndPoints.createExpenseReimbursement;
    print(expensesDataList);
    Dio dio = new Dio();
    try {
      Map<String, dynamic> expenseData = {
        "employee": "$employee_code",
        "designation": "Sales Executive",
        "route": route.toString(),
        "mode": "Bike",
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "amount": expense["amount"],
          "expense_date": expense["expense_date"],
          "file_type": expense["file_type"],
          "description": expense["description"],
          "from": expense["from"],
          "kilometer": expense["kilometer"],
          "is_vehicle": expense["is_vehicle"],
          "to": expense["to"],
          "expense_mode": expense["expense_mode"],
          "custom_fare": expense["custom_fare"],
          "fare_per_kilometer": expense["fare_per_kilometer"],
          "attach": expense["image"],
        });
        print(expenseData);
        print(attachmentslist.length);
        print(expense["image"].length);
        dio.options.headers["Authorization"] = "$token";
        Response response = await dio.post(
          url,
          options: Options(headers: {
            HttpHeaders.contentTypeHeader: "application/json",
          }),
          data: expenseData,
        );
        if (response.statusCode == 200) {
          print(response.data);
          isLoading(false);
          showToast("Expense reimbursement added successfully");
          Get.back();
          Get.back();
        }
      }
    } catch (error) {
      isLoading(false);
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      update();
      throw Exception(error);
    }
    return null;
  }

  viewExpenseAPICall() async {
    try {
      isLoading(true);
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";

      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewExpense;
      Dio dio = Dio();
      // var body = {
      //   'filters':
      //   '{"from_date": "$from_date", "to_date":"$to_date","limit":"$itemCount","start":"$startCount"}'
      // };
      var body = {
        "filters":
            '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}", "limit":$itemCount, "start": $startCount}'
      };
      print(url);
      print(body);
      print(token);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print("Expensee${response.data}");
      if (response.statusCode == 200) {
        ViewExpenseReimbursementModel result =
            ViewExpenseReimbursementModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view expense:${e.response?.data}');
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  viewExpense() async {
    try {
      isLoading1(true);
      List<Message> data = await viewExpenseAPICall();
      if (data.isNotEmpty) {
        List<Message> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        expenseList.addAll(newSalesList);
        update();
      }
      print('array length:${expenseList.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view expense:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading1(false);
    }
    return null;
  }

  Future<List<ClaimTypes>> getClaimTypes() async {
    List<ClaimTypes> typeList = [];
    expenseTypeList.clear();
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getClaimTypes;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response =
          await dio.get(url, queryParameters: {"limit_page_length": "500"});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        typeList.clear();
        jsonData
            .map((e) =>
                typeList.add(ClaimTypes(expense_type: e['name'], amount: 0.0)))
            .toList();
      }
      claimTypeList = typeList;
      addingExpenseTypes();
      print(expenseTypeList.toString());
      update();
      return typeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future getNameAndDesignation() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getNameAndDesignation;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url);
      print(url);
      print(response.data);
      if (response.statusCode == 200) {
        if ((response.data is Map && response.data.containsKey("message")) &&
            response.data['message'].isNotEmpty) {
          var name = response.data['message']['employee_name'];
          employee_code = response.data['message']['name'] ?? "";
          var designation = response.data['message']['designation'];
          nameController.text = name.toString();
          designationController.text = designation.toString();
        }
      }
      update();
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<void> sendExpenseEditToBackend(
      List<Map<String, dynamic>> expensesDataList) async {
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy-MM-dd');
    formattedDate = formatter.format(now);
    print(formattedDate);
    var token = await getSavedObject("token");
    final Dio dio = Dio();
    try {
      String url =
          ApiConfigs.BASE_URL + ApiEndPoints.postEditExpenseReimbursement;
      print(url);
      Map<String, dynamic> expenseData = {
        "expense_claim": claimIdToSend,
        "posting_date": formattedDate,
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "default_account": expense["default_account"],
          "amount": expense["amount"],
          "attach": expense["image"]??""
        });
      }
      print(jsonEncode(expenseData));
      dio.options.headers["Authorization"] = "$token";
      Response response = await dio.post(
        url,
        data: expenseData,
          options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",})
      );
      if (response.statusCode == 200) {
        showToast('Expense edited successfully');
        Get.back();
        Get.back();
      } else {
        print('Failed to send expense edit: ${response.statusCode}');
      }
    } catch (e) {
      print('Error while sending expense edit: $e');
    }
  }


  void editExpenseToSend(
      {required String expenseType,
      required String defaultAccount,
      required double amount,
      required String image}) {
    final existingExpenseIndex = expensesToSend.indexWhere(
      (expense) => expense['expense_type'] == expenseType,
    );

    if (existingExpenseIndex != -1) {
      expensesToSend[existingExpenseIndex] = {
        "expense_type": expenseType,
        "amount": amount,
        "default_account": defaultAccount,
        "image": image
      };
    } else {
      expensesToSend.add({
        "expense_type": expenseType,
        "amount": amount,
        "default_account": defaultAccount,
        "image": image
      });
    }
  }

  void addOrUpdateExpense(
      {required String expenseType,
      required double amount,
      required String expenseDate,
      required String fileType,
      required String description,
      required String from,
      required String kilometer,
      required String isVehicle,
      required String to,
      required String expenseMode,
      required String customFare,
      required String farePerKilometer,
      required String image}) {
    final existingExpenseIndex = expensesToSend.indexWhere(
      (expense) => expense['expense_type'] == expenseType,
    );

    if (existingExpenseIndex != -1) {
      expensesToSend[existingExpenseIndex] = {
        "expense_type": expenseType,
        "amount": amount,
        "expense_date": expenseDate,
        "file_type": fileType,
        "description": description,
        "from": from,
        "kilometer": kilometer,
        "is_vehicle": isVehicle,
        "to": to,
        "expense_mode": expenseMode,
        "custom_fare": customFare,
        "fare_per_kilometer": farePerKilometer,
        "image": image
      };
    } else {
      expensesToSend.add({
        "expense_type": expenseType,
        "amount": amount,
        "expense_date": expenseDate,
        "file_type": fileType,
        "description": description,
        "from": from,
        "kilometer": kilometer,
        "is_vehicle": isVehicle,
        "to": to,
        "expense_mode": expenseMode,
        "custom_fare": customFare,
        "fare_per_kilometer": farePerKilometer,
        "image": image
      });
    }
  }

  bool isLoading2 = false;
  EditExpense? editExpense;
  final Dio dio = Dio();
  String? claimIdToSend;

  Future<void> fetchExpenseEditData(String claimId) async {
    int retryCount = 0;
    const maxRetries = 3;
    debugPrint("The Claim id id ${claimId}");
    claimIdToSend=claimId;
    nameController.clear();
    designationController.clear();
    dateController.clear();
    route = "";
    modes = null;
    fromPlacenameController.clear();
    toPlacenameController.clear();
    kilometerController.clear();
    fareController.clear();
    valueController.clear();
    dropdownItems.clear();
    var token = await getSavedObject("token");
    Dio dio = Dio();
    dio.options.headers["Authorization"] = "$token";
    try {
      var url = ApiConfigs.BASE_URL + ApiEndPoints.expenseClaimEDit;
      print(url);
      Map<String, dynamic> queryParams = {"claim_id": claimId};
      Response response = await dio.get(url, queryParameters: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = response.data;
        if (jsonResponse != null && jsonResponse['message'] != null) {
          if (jsonResponse != null && jsonResponse['message'] != null) {
            var expenseData = jsonResponse['message']['message'][0];
            editExpense = EditExpense.fromJson(expenseData);
            print('Expense Name: ${editExpense?.name}');
            print('Employee Name: ${editExpense?.employeeName}');
            print('Total Amount Claimed: ${editExpense?.totalClaimedAmount}');
            nameController.text = editExpense?.employeeName ?? "";
            designationController.text = editExpense?.department ?? "";
            dateController.text =
                getFormattedDate(editExpense?.postingDate ?? "");
            route = routeList.firstWhere(
              (r) => r == editExpense?.route,
              orElse: () => '',
            );
            modes = modesList.firstWhere(
              (mode) => mode.name == editExpense?.mode,
              orElse: () => modesList.first,
            );
            fromPlacenameController.text =
                editExpense?.expenses?.first.from ?? "";
            toPlacenameController.text = editExpense?.expenses?.first.to ?? "";
            kilometerController.text =
                editExpense?.expenses?.first.kilometer.toString() ?? "";
            fareController.text =
                editExpense?.expenses?.first.fare.toString() ?? "";
            if (editExpense?.expenses != null) {
              for (var expense in editExpense!.expenses!) {
                valueController.text = '';
                final expenseType = expense.expenseType;
                print('Expense Type: $expenseType');
                print('Expense Amount: ${expense.amount}');
                valueController =
                    TextEditingController(text: expense.amount.toString());
                if (expenseType?.isNotEmpty == true &&
                    !dropdownItems.contains(expenseType)) {
                  dropdownItems.add(expenseType!);
                  expenseTypeList.remove(expenseType);
                  editExpenseToSend(
                    expenseType: expenseType ?? "",
                    defaultAccount: "Food Allowance - GNG",
                    amount: expense.amount ?? 0.00,
                    image:expense.attatch??"",
                  );
                }
              }
            }
          }
          print(expensesToSend);
        } else {
          print('Error: Invalid JSON structure.');
        }
      } else {
        print(
            'Error: Failed to fetch data, status code: ${response.statusCode}');
      }
    } on DioException catch (dioError) {
      if (dioError.type == DioExceptionType.connectionTimeout ||
          dioError.type == DioExceptionType.receiveTimeout) {
        print('Connection timeout occurred. Retrying...');
      } else if (dioError.type == DioExceptionType.badResponse) {
        print('Server error: ${dioError.response?.statusCode}');
        showToast(
            "Oops, something went wrong: ${dioError.response?.statusCode}");
      } else if (dioError.type == DioExceptionType.unknown) {
        print('Unexpected error: ${dioError.message}');
        showToast("Unexpected error occurred.");
      } else {
        showToast("Oops, something went wrong.");
      }
      retryCount++;
      if (retryCount >= maxRetries) {
        rethrow; // Re-throw the exception if retries are exhausted
      }
    } finally {
      isLoading2 = false;
      update();
    }
  }
}

class ClaimTypes {
  dynamic expense_type;
  dynamic amount = 0.0;

  // dynamic from;
  // double kilometer=0.0;
  // dynamic expense_mode;
  // dynamic to;
  // double fare=0.0;

  // ClaimTypes({required this.expense_type,required this.amount,required this.from,required this.kilometer,required this.expense_mode,required this.to,required this.fare});
  ClaimTypes({required this.expense_type, required this.amount});

//    @override
//    String toString(){
//      return '{"expense_type": "$expense_type","amount": "$amount","from": "$from","kilometer": "$kilometer","expense_mode": "$expense_mode","to": "$to","fare": "$fare"}';
// }
}
