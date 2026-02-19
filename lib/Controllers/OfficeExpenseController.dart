import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Controllers/ExpenseReimbursementController.dart';
import 'package:grain_n_grace/Controllers/NewSalesOrderController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class OfficeExpenseController extends GetxController {
  @override
  void onInit() {
    dateController.text = fetchDateInitially();
    super.onInit();
  }

  TextEditingController dateController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController fromPlaceController = TextEditingController();
  TextEditingController toPlaceController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  String? formattedDate;
  String employee_code = '';
  bool checkValue = false;
  final ImagePicker picker = ImagePicker();
  File? attachment = null;
  List<Modes> modesList = [];
  List<File?> attachmentslist = [];
  List<ClaimTypes> claimTypeList = [];
  List<Map<String, dynamic>> expensesToSend = [];
  List<String> expenseType = [];
  List<String> dropdownItems = [];
  String mode = '';
  Modes? modes;
  double value = 0.0;
  String distributor_name = '';
  String base64Image = '';
  List<String?> base64List = [];
  String fetchDateInitially() {
    var now = DateTime.now();
    var formatter = DateFormat('dd MMM yyyy');
    String formattedDate = formatter.format(now);
    print(formattedDate);
    return formattedDate;
  }

  void addingExpenseTypes() {
    for (var i = 0; i < claimTypeList.length; i++) {
      expenseType.add(claimTypeList[i].expense_type);
    }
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
              expenseDate: convertDateFormat(dateController.text),
              amount: value,
              expenseType: dropdownItems[index],
              fileType: "jpg",
              description: "Expense",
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

  String convertDateFormat(String inputDate) {
    return DateFormat('yyyy-MM-dd')
        .format(DateFormat('dd MMM yyyy').parse(inputDate));
  }

  Future getNameAndDesignation() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getNameAndDesignation;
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

  void createOfficeExpense() {
    if (dateController.text.isEmpty) {
      showToast("Date Must Not Be Empty");
    } else if (fromPlaceController.text.isEmpty) {
      showToast("FromPlace Name Must Not be Empty");
    } else if (toPlaceController.text.isEmpty) {
      showToast("Destination Must Not Be Empty");
    } else if (fareController.text.isEmpty) {
      showToast("Fare Must Not Be Empty");
    } else if (kilometerController.text.isEmpty) {
      showToast("KiloMeter Must Not Be Empty");
    } else {
      sendOfficeExpenseEditToBackend(expensesToSend);
    }
  }

  Future<void> sendOfficeExpenseEditToBackend(
      List<Map<String, dynamic>> expensesDataList) async {
    if (dateController.text.isNotEmpty) {
      print('Parsing date: ${dateController.text}');
      DateTime parsedDate =
          DateFormat('dd MMM yyyy').parse(dateController.text.trim());
      formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      print(formattedDate);
    } else {
      print('Date input is empty.');
    }
    var token = await getSavedObject("token");
    final Dio dio = Dio();
    try {
      String url = ApiConfigs.BASE_URL + ApiEndPoints.createOfficeExpense;
      Map<String, dynamic> expenseData = {
        "employee": "${employee_code.toString()}",
        "is_office_visit": 1,
        "expenses": []
      };
      for (int i = 0; i < expensesDataList.length; i++) {
        var expense = expensesDataList[i];
        expenseData["expenses"].add({
          "expense_date": formattedDate,
          "amount": expense["amount"] ?? 0.00,
          "expense_type": expense["expense_type"],
          "file_type": expense["file_type"] ?? 'jpg',
          "description": expense["description"] ?? 'Expense',
          "image": expense["image"] ?? ""
        });
      }
      print(jsonEncode(expenseData));
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(
        url,
        data: jsonEncode(expenseData),
      );
      if (response.statusCode == 200) {
        showToast('${response.data["message"]["message"]}');
        print('${response.data["message"]["message"]}');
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

  void addOrUpdateExpense(
      {required String expenseDate,
      required double amount,
      required String expenseType,
      required String fileType,
      required String description,
      required String image}) {
    final existingExpenseIndex = expensesToSend.indexWhere(
      (expense) => expense['expense_type'] == expenseType,
    );

    if (existingExpenseIndex != -1) {
      expensesToSend[existingExpenseIndex] = {
        "expense_date": expenseDate,
        "amount": amount,
        "expense_type": expenseType,
        "file_type": fileType,
        "description": description,
        "image": image
      };
    } else {
      expensesToSend.add({
        "expense_date": expenseDate,
        "amount": amount,
        "expense_type": expenseType,
        "file_type": fileType,
        "description": description,
        "image": image
      });
    }
  }

  Future<List<ClaimTypes>> getClaimTypes() async {
    List<ClaimTypes> typeList = [];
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
      print(expenseType.toString());
      update();
      return typeList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }
}
