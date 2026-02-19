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
import 'package:grain_n_grace/Controllers/NewSalesOrderController.dart';
import 'package:grain_n_grace/Model/EditExpenseModel.dart';
import 'package:grain_n_grace/Model/GetExpenseReimbursementModel.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Utils/GeneralDateFormat.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import '../Configs/ApiConfigs.dart';

import '../Model/ViewExpenseReimbursementModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ExpenseReimbursementController extends GetxController {
  RxBool isLoading = false.obs;
  List<Message> expenseList = <Message>[].obs;

  int i = 0;
  int itemCount = 20;
  int startCount = 0;
  String employeeId = "";
  var loadMore = false.obs;
  double? Value;
  RxBool isLoading1 = false.obs;
  List<String> dropdownItems = [];
  List<GetExpenseClaim> editExpenseItems = [];
  List<String> textFieldValues = [];
  String base64Image = '';
  String? selectedExpenseTypeEdit;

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
  List<Employee> employeeList = [];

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
  String selectedValue = 'Add Bill';
  List<String?> base64List = [];
  double value = 0.0;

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
        final File finalImage = File(compressedFile.path);
        if (attachmentslist.length <= index) {
          attachmentslist.length = index + 1;
        }
        if (base64List.length <= index) {
          base64List.length = index + 1;
        }
        if (attachmentslist[index]?.path != finalImage.path) {
          attachmentslist[index] = finalImage;
          final bytes = await finalImage.readAsBytes();
          base64List[index] = base64Encode(bytes);
          addOrUpdateExpense(
              expenseType: dropdownItems[index].toString(),
              amount: value,
              expenseDate: dateController.text,
              fileType: "jpg",
              description: "Expense",
              from: fromPlacenameController.text,
              kilometer: kilometerController.text,
              isVehicle: "1",
              to: toPlacenameController.text,
              expenseMode: "Cash",
              customFare: 0.00,
              farePerKilometer: 0.00,
              image: base64List[index] ?? "");
          print(expensesToSend);
        }
      }
    } else {
      if (attachmentslist.length > index) {
        attachmentslist[index] = null;
      }
      if (base64List.length > index) {
        base64List[index] = null;
      }
    }
    update();
  }

  Future<void> getImageForEdit(ImageSource media, int index) async {
    final XFile? img = await picker.pickImage(source: media);
    if (img != null) {
      print('image size: ${await File(img.path).length()}');
      final XFile? croppedFile = await cropImage(img);
      final XFile? compressedFile =
          croppedFile != null ? await compressFile(croppedFile) : croppedFile;
      if (compressedFile != null) {
        final File finalImage = File(compressedFile.path);
        if (attachmentslist.length <= index) {
          attachmentslist.length = index + 1;
        }
        if (base64List.length <= index) {
          base64List.length = index + 1;
        }
        if (attachmentslist[index]?.path != finalImage.path) {
          attachmentslist[index] = finalImage;
          final bytes = await finalImage.readAsBytes();
          base64List[index] = base64Encode(bytes);
          editExpenseToSend(
              expenseType: dropdownItems[index].toString(),
              amount: value != null && value != 0.0
                  ? value
                  : expensesToSend[index]["amount"],
              image: base64List[index] ?? "",
              fromPlace: fromPlacenameController.text,
              toPlace: toPlacenameController.text,
              kilometer: kilometerController.text);
          print(expensesToSend);
        }
      }
    } else {
      if (attachmentslist.length > index) {
        attachmentslist[index] = null;
      }
      if (base64List.length > index) {
        base64List[index] = null;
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
              CropAspectRatioPreset.ratio3x2,
            ]),
        IOSUiSettings(
          title: 'Crop your image',
          aspectRatioPresets: [
            CropAspectRatioPreset.ratio3x2,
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

  bool isButtonDisabled = false;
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
        "designation": "${designationController.text}",
        "route": route.toString(),
        "mode": "$mode",
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "amount": expense["amount"],
          "expense_date": dateController.text,
          "file_type": expense["file_type"],
          "description": expense["description"],
          "from": expense["from"],
          "kilometer": expense["kilometer"],
          "is_vehicle": expense["is_vehicle"],
          "to": expense["to"],
          "expense_mode": expense["expense_mode"],
          "custom_fare": expense["custom_fare"],
          "fare_per_kilometer": expense["fare_per_kilometer"],
          "image": expense["image"],
        });
      }
      print(expenseData);
      print(attachmentslist.length);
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
            '{"month":"${DateFormat("MMMM").format(month!)}","year":"${DateFormat("yyyy").format(month!)}","limit":$itemCount,"start":$startCount,"employee":"$employeeId"}'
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
          print("the eomployee code feteched for expense is${employee_code}");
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
    print(dateController.text);
    if (dateController.text.isNotEmpty) {
      print('Parsing date: ${dateController.text}');
      DateTime parsedDate =
          DateFormat('dd MMM yyyy').parse(dateController.text.trim());
      formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      print(formattedDate);
    } else {
      print('Date input is empty.');
    }
    print(formattedDate);
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    final Dio dio = Dio();
    try {
      String url =
          ApiConfigs.BASE_URL + ApiEndPoints.postEditExpenseReimbursement;
      print(url);
      Map<String, dynamic> expenseData = {
        "expense_claim": claimIdToSend,
        "posting_date": formattedDate,
        "customer": customers?.customerId.toString(),
        "route": route,
        "mode": modes?.name.toString(),
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        expenseData["expenses"].add({
          "expense_type": expense["expense_type"],
          "amount": expense["amount"],
          "file_type": "jpg",
          "description": "Expense",
          "from": fromPlacenameController.text,
          "kilometer": kilometerController.text,
          "to": toPlacenameController.text,
          "attach": expense["image"] ?? "",
        });
      }
      print(jsonEncode(expenseData));
      Response response = await dio.post(
        url,
        data: expenseData,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      if (response.statusCode == 200) {
        print(response.data);
        showToast('Expense edited successfully');
        Get.back();
        Get.back();
      } else {
        print('Failed to send expense edit: ${response.statusCode}');
      }
    } catch (e) {
      print('Error while sending expense edit: $e');
      showErrorToast(e.toString());
    }
  }

  void editExpenseToSend({
    required String expenseType,
    double? amount,
    String? image,
    String? fromPlace,
    String? toPlace,
    String? kilometer,
  }) {
    final existingExpenseIndex = expensesToSend.indexWhere(
      (expense) => expense['expense_type'] == expenseType,
    );

    if (existingExpenseIndex != -1) {
      final existingExpense = expensesToSend[existingExpenseIndex];

      expensesToSend[existingExpenseIndex] = {
        "expense_type": expenseType,
        "amount": amount ?? existingExpense["amount"],
        "image": image?.isNotEmpty == true ? image : existingExpense["image"],
        "fromPlace": fromPlace ?? existingExpense["fromPlace"],
        "toPlace": toPlace ?? existingExpense["toPlace"],
        "kilometer": kilometer ?? existingExpense["kilometer"],
      };
    } else {
      expensesToSend.add({
        "expense_type": expenseType,
        "amount": amount ?? 0.0,
        "image": image ?? "",
        "fromPlace": fromPlace ?? "",
        "toPlace": toPlace ?? "",
        "kilometer": kilometer ?? ""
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
      required double customFare,
      required double farePerKilometer,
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
    textFieldValues.clear();
    claimIdToSend = claimId;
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
    attachmentslist.clear();
    var token = await getSavedObject("token");
    Dio dio = Dio();
    dio.options.headers["Authorization"] = "$token";
    print(token);
    try {
      var url = ApiConfigs.BASE_URL + ApiEndPoints.expenseClaimEDit;
      print(url);
      Map<String, dynamic> queryParams = {"claim_id": claimId};
      Response response = await dio.get(url, queryParameters: queryParams);
      print(response.toString());
      if (response.statusCode == 200) {
        var jsonResponse = response.data;
        if (jsonResponse != null && jsonResponse['message'] != null) {
          if (jsonResponse != null && jsonResponse['message'] != null) {
            var expenseData = jsonResponse['message']['message'][0];
            editExpense = EditExpense.fromJson(expenseData);
            nameController.text = editExpense?.employeeName ?? "";
            designationController.text = editExpense?.department ?? "";
            print("Expense Date: ${editExpense?.expenses?.first.expenseDate}");
            if (editExpense?.expenses?.first.expenseDate != null) {
              dateController.text = getFormattedDate(
                      editExpense?.expenses!.first.expenseDate ?? "") ??
                  "";
            } else {
              dateController.text = "";
            }
            route = routeList.firstWhere(
              (r) => r == editExpense?.route,
              orElse: () => '',
            );
            modes = modesList.firstWhere(
              (mode) => mode.name == editExpense?.mode,
              orElse: () => modesList.first,
            );
            customers = distributorList.firstWhere(
              (customer) => customer == editExpense?.customer,
              orElse: () => distributorList.first,
            );
            fromPlacenameController.text =
                editExpense?.expenses?.first.from ?? "";
            toPlacenameController.text = editExpense?.expenses?.first.to ?? "";
            kilometerController.text =
                editExpense?.expenses?.first.kilometer.toString() ?? "";
            fareController.text =
                editExpense?.expenses?.first.fare.toString() ?? "";
            fareController.text = modes?.fare.toString() ?? '';
            if (editExpense?.expenses != null) {
              for (int i = 0; i < editExpense!.expenses!.length; i++) {
                final expense = editExpense!.expenses![i];
                valueController.text = '';
                final expenseType = expense.expenseType;
                textFieldValues.add(expense.amount.toString());
                if (expenseType?.isNotEmpty == true &&
                    !dropdownItems.contains(expenseType)) {
                  dropdownItems.add(expenseType!);
                  expenseTypeList.remove(expenseType);
                  if (expense.attatch?.isNotEmpty ?? false) {
                    Uint8List bytes = base64Decode(expense.attatch!);
                    final tempDir = await getTemporaryDirectory();
                    final file = await File(
                            '${tempDir.path}/attachment_${DateTime.now().millisecondsSinceEpoch}.png')
                        .create();
                    await file.writeAsBytes(bytes);
                    if (attachmentslist.length <= i) {
                      attachmentslist.length = i + 1;
                    }
                    attachmentslist[i] = file;
                  } else {
                    if (attachmentslist.length <= i) {
                      attachmentslist.length = i + 1;
                    }
                    attachmentslist[i] = null;
                  }
                  editExpenseToSend(
                    expenseType: expenseType ?? "",
                    amount: expense.amount ?? 0.00,
                    image: expense.attatch == null ? "" : expense.attatch!,
                    fromPlace: fromPlacenameController.text,
                    toPlace: toPlacenameController.text,
                    kilometer: kilometerController.text,
                  );
                  print(editExpense);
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
