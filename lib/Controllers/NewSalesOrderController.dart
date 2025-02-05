import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Model/ThirdSalesOrderModel.dart';
import 'package:grain_n_grace/Model/ViewThirdCustomerModel.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import '../Configs/ApiConfigs.dart';
import '../Model/TaxTemplateModel.dart';
import '../Model/TerritoryModel.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class NewThirdSalesOrderController extends GetxController {
  List<Customer> customerIdAndName = [];
  List<Customer> thirdCustomerList = [];
  List<Customer> secondaryCustomerIdAndName = [];
  List<String> secondaryCustomerIdAndName2 = [];
  List<ItemData> itemCodeType = [];
  TextEditingController dateController = TextEditingController(
      text: DateFormat('dd MMM yyyy').format(DateTime.now()));
  TextEditingController rateController = TextEditingController();
  String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  TextEditingController quantityController = TextEditingController();
  TextEditingController basicAmountController = TextEditingController();
  List<TaxTemplateData> taxTemplateList = [];
  String tax = "";
  String? salesOrderId;
  TaxTemplateData? taxTemplate;
  bool intialCallForTax = false;
  RxBool isLoading = false.obs;
  List<TaxTemplateData> totalTaxTemplateList = [];
  String distributorName = "";
  String thirdCustomer = "";
  TextEditingController finalAmountController = TextEditingController();
  String itemCode = '';
  String itemName = '';
  Message1? data;
  String route = '';
  Customer? customers;
  Customer? customers2;
  Customer? customer3;
  List<Map<String, dynamic>> orderitems = [];
  List<String> routeData = <String>[].obs;
  List<Map<String, dynamic>> taxesitems = [];
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController itemNameController = TextEditingController();
  TextEditingController taxController = TextEditingController();
  TextEditingController schemeController = TextEditingController();
  TextEditingController customerNameControler = TextEditingController();
  TextEditingController shopAddressController = TextEditingController();
  String? secondaryCustomer;
  String? primaryCustomer;
  List<Map<String, dynamic>> filteredOrderItems = [];
  ItemData? itemCode1;

  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getRoute();
  }

  Future<void> selectDatePicker(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      //2023-03-06
      selectedDate = DateFormat('yyyy-MM-dd').format(date);
      dateController.text = DateFormat('dd MMM yyyy').format(date);
    }
  }

  getTaxAndItems({String taxItemCode = '', String limit = "50"}) async {
    print("taaxx");
    try {
      var token = await getSavedObject("token");
      print(token);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.taxTemplate;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var body;
      print(taxItemCode.isEmpty);
      if (taxItemCode.isEmpty) {
        url = ApiConfigs.BASE_URL + ApiEndPoints.taxTemplateEmptyState;
        body = {'filters': '{"limit":"50","start":"0","type":"Out"}'};
      } else {
        body = {
          'filters':
          '{"limit":"50","start":"0","item":"$taxItemCode","type":"Out","customer":"$distributorName"}'
        };
      }
      print(url);
      print(body);
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        taxTemplateList.clear();
        taxTemplate = null;
        tax = '';
        TaxTemplateModel result = TaxTemplateModel.fromJson(response.data);
        if(result.message.first.success==false&&result.message.first.error.isNotEmpty){
          showToast(result.message.first.error.toString());
        }
        if (!intialCallForTax) {
          result.message.map((e) => totalTaxTemplateList.add(e)).toList();
          result.message.map((e) => taxTemplateList.add(e)).toList();
          intialCallForTax = true;
        } else {
          result.message.map((e) => taxTemplateList.add(e)).toList();
        }
        if (taxTemplateList.isNotEmpty && taxItemCode.isNotEmpty) {
          taxTemplate = taxTemplateList.first;
          tax = taxTemplate!.taxTemplate;
        }
        print(tax);
        update();
      }
    } catch (error, stackTrace) {
      print(stackTrace);
      if (error is DioException) {
        print("erroPricelist: ${error.response!.data}");
        showToast(error.response?.data['exception'] ?? "Error occured");
      }
      showErrorMessage(error);
    }
  }

  addItems() {
    Map<String, dynamic> data = {
      "item_code": "$itemCode",
      "item_name": "$itemName",
      "qty": "${quantityController.text.trim()}",
      "base_rate": "${rateController.text.trim()}",
      "base_amount": "${basicAmountController.text.trim()}",
      "item_tax_template": tax,
      "warehouse": "Stores - FIPL"
    };
    TaxTemplateData? taxTemplateData = getTaxTemplateFromItemName(tax);
    print(taxTemplateData?.taxTemplate ?? "NO");
    final isItemPresentInList = taxesitems.firstWhereOrNull((element) =>
    element['tax_template'] == data["item_tax_template"]
        .split(' ')
        .first);
    if (taxTemplateData != null) {
      taxTemplateData.taxes.forEach((e) {
        if (!e.taxType.contains('INPUT') && isItemPresentInList == null) {
          Map<String, dynamic> taxdata = {
            "dont_recompute_tax": 0,
            "charge_type": "On Net Total",
            "account_head": "${e.taxType}",
            "description": "${e.taxType
                .split(' ')
                .first}",
            "tax_template": data["item_tax_template"]
                .split(' ')
                .first,
            // "rate": e.taxRate,
            // "tax_amount": 0,
            // "total": "${basicAmountController.text.trim()}",
            // "base_tax_amount": 0,
            // "base_total": "${basicAmountController.text.trim()}",
          };
          taxesitems.add(taxdata);
        }
      });
    }
    orderitems.add(data);
    for (var item in orderitems) {
      Map<String, dynamic> filteredItem = {
        "item_code": item["item_code"],
        "qty": item["qty"],
        "base_rate": item["base_rate"]
      };
      filteredOrderItems.add(filteredItem);
    }
    itemCode = '';
    itemName = '';
    taxTemplate = null;
    tax = '';
    itemNameController.clear();
    quantityController.clear();
    rateController.clear();
    basicAmountController.clear();
    print(orderitems);
    update();
  }

  String getFinalAmount() {
    dynamic totalAmount = 0;
    print(orderitems.toString());
    orderitems.forEach((element) {
      totalAmount = totalAmount + getTotalTax(element);
    });
    print('total amount ${totalAmount}');
    return totalAmount.toStringAsFixed(2);
  }

  TaxTemplateData? getTaxTemplateFromItemName(String itemTaxTemplate) {
    TaxTemplateData? tempTemlate;
    tempTemlate = taxTemplateList.firstWhereOrNull((element) {
      if (element.taxTemplate == itemTaxTemplate) {
        tax = element.taxTemplate;
        return true;
      }
      return false;
    });
    // for (var element in totalTaxTemplateList) {
    //   if (element.taxTemplate == itemTaxTemplate) {
    //     return element;
    //   }
    // }
    return tempTemlate;
  }

  double getTotalTax(Map<String, dynamic> item, {bool isTaxOnly = false}) {
    print(item.toString());
    double taxRate = getTaxFromTaxString(item['item_tax_template']) ?? 1;
    print(item['base_amount']);
    if (isTaxOnly) {
      return (double.parse(item['base_amount']) / 100) * taxRate;
    } else {
      return double.parse(item['base_amount']) +
          (double.parse(item['base_amount']) / 100) * taxRate;
    }
  }

  double getTaxRateAndCharges() {
    double totalTaxRate = 0;
    orderitems.forEach((element) {
      totalTaxRate = totalTaxRate + getTotalTax(element, isTaxOnly: true);
    });
    return totalTaxRate;
  }

  double? getTaxFromTaxString(String taxRateANDCharges) {
    double taxRate = 0;
    // double? totalSum = taxRateANDCharges
    //     .split('+')
    //     .map((str) => double.tryParse(str.trim()) ?? 0)
    //     .reduce((a, b) => a + b);
    for (var element in totalTaxTemplateList) {
      if (element.taxTemplate == taxRateANDCharges) {
        element.taxes.forEach((element) {
          taxRate = taxRate + element.taxRate;
        });

        return taxRate;
      }
    }
    return null;
  }

  Future<void> postThirdSalesOrder() async {
    String token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String url = ApiConfigs.BASE_URL + ApiEndPoints.createThirdSalesOrder;
    Dio dio = Dio();
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    print("function processing");
    final Map<String, dynamic> salesOrderData = {
      "delivery_date": selectedDate,
      "primary_customer": distributorName,
      "secondary_customer": "ECUST0001",
      "third_customer":"TH-CUST-00003",
      "items": filteredOrderItems
    };
    print(salesOrderData);
    try {
      var response = await dio.post(
        url,
        options: Options(
          headers: headers,
        ),
        data: jsonEncode(salesOrderData)
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        showToast('Sales order posted successfully');
        Get.back();
        Get.back();
        print('Sales order posted successfully');
      } else {
        print(
            'Failed to post sales order. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      print('Error occurred: ${e.response?.data ?? e.message}');
      showErrorToast('Error occurred: ${e.response?.data ?? e.message}');
    }
  }

  Future<void> createThirdCustomer() async {
    final Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    String filePath = attachment?.path ?? "";
    Map<String, dynamic> customerData = {
      "customer": customerNameControler.text,
      "secondary_customer": "ECUST0001",
      "primary_customer": primaryCustomer?.trim(),
      "mobile_no": mobileNoController.text,
      "shop_address": shopAddressController.text,
      "route": route,
      "image": base64EncodeFile(filePath),
      "file_type": "jpg"
    };
    try {
      var response = await dio.post(
        ApiConfigs.BASE_URL + ApiEndPoints.createThirdCustomer,
        options: Options(
          headers: headers,
        ),
        data: customerData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Customer Created SuccessFully");
        customerNameControler.clear();
        mobileNoController.clear();
        shopAddressController.clear();
        showToast("Third Customer Created Successfully");
        Get.back();
        Get.back();
        attachment = null;
      } else {
        print('Error: ${response.statusCode} - ${response.data}');
      }
    } on DioException catch (e) {
      print('Request failed: ${e.response?.statusCode}, ${e.response?.data}');
      showErrorToast(e.response?.data.toString());
    }
  }

  final ImagePicker picker = ImagePicker();
  File? attachment;

  Future<void> getImageFromCamera(ImageSource media) async {
    var img = await picker.pickImage(source: media);
    if (img != null) {
      print('image size: ${await File(img.path).length()}');
      final XFile? croppedFile = await cropImage(img);
      final XFile? compressedFile =
      croppedFile != null ? await compressFile(croppedFile) : croppedFile;
      attachment = File(compressedFile?.path ?? "");
      update();
    } else {
      print('No image selected.');
    }
  }

  Future<XFile> compressFile(XFile file) async {
    print('Compressing file...');
    final String targetPath = file.path.replaceFirst(
        file.path
            .split("/")
            .last, "compressed_${file.path
        .split("/")
        .last}");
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
      print('Compressed file name: ${result.path
          .split("/")
          .last}');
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

  void checkingValues() {
    bool allConditionsMet = true;
    if (primaryCustomer == null) {
      showToast("Primary Customer Must Not be Empty");
      allConditionsMet = false;
    }
    if (customerNameControler.text.trim().isEmpty) {
      showToast("Customer Name Must Not be Empty");
      allConditionsMet = false;
    }
    if (secondaryCustomer == null) {
      showToast("Secondary Customer Must Not be Empty");
      allConditionsMet = false;
    }
    if (mobileNoController.text.trim().isEmpty) {
      showToast("Mobile Number Must Not be Empty");
      allConditionsMet = false;
    }
    if (shopAddressController.text.trim().isEmpty) {
      showToast("Shop Address Must Not be Empty");
      allConditionsMet = false;
    }
    if (allConditionsMet) {
      print("Creating Third Customer");
      createThirdCustomer();
    }
  }

  void checkingValuesForEditing() {
    bool allConditionsMet = true;
    if (primaryCustomer == null) {
      showToast("Primary Customer Must Not be Empty");
      allConditionsMet = false;
    }
    if (customerNameControler.text.trim().isEmpty) {
      showToast("Customer Name Must Not be Empty");
      allConditionsMet = false;
    }
    if (secondaryCustomer == null) {
      showToast("Secondary Customer Must Not be Empty");
      allConditionsMet = false;
    }
    if (mobileNoController.text.trim().isEmpty) {
      showToast("Mobile Number Must Not be Empty");
      allConditionsMet = false;
    }
    if (shopAddressController.text.trim().isEmpty) {
      showToast("Shop Address Must Not be Empty");
      allConditionsMet = false;
    }
    if (allConditionsMet) {
      print("Creating Third Customer");
      sendThirdCustomerEdit();
    }
  }


  String? base64EncodeFile(String? filePath) {
    try {
      // Check if filePath is null
      if (filePath == null) {
        return null;
      }
      File file = File(filePath);
      if (!file.existsSync()) {
        return null;
      }
      List<int> fileBytes = file.readAsBytesSync();
      String base64String = base64Encode(fileBytes);
      return base64String;
    } catch (e) {
      print('Error encoding file to Base64: $e');
      return null;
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
      var response = await dio.get(url,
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

  List<ThirdSalesOrderModel> thirdsalescontrollerlist = <ThirdSalesOrderModel>[];
  var isLoading1 = false.obs;


  Future<void> fetchThirdSalesData(int index) async {
    var token = await getSavedObject("token");
    Dio dio = Dio();
    try {
      isLoading.value = true;
      var url = ApiConfigs.BASE_URL +
          ApiEndPoints.viewThirdSalesOrder +
          '?fields=["*"]';
      print(url);
      dio.options.headers["Authorization"] = "$token";
      Map<String,dynamic> body = {
          "owner": "fathih.m@wahni.com",
          "primary_customer": "",
          "secondary_customer": "",
          "third_customer": ""
             };
      var response = await dio.get(url,queryParameters: body);
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = response.data;
        print("The response is $responseData");
        List<dynamic> dataList = responseData['message']['message'];
        print("function");
        if (dataList.isNotEmpty) {
          thirdsalescontrollerlist.clear();
          thirdsalescontrollerlist.addAll(
            dataList
                .map((json) => ThirdSalesOrderModel.fromJson(json))
                .toList(),

          );
         salesOrderId=thirdsalescontrollerlist[index].name.toString();
        for (int i = 0; i < customerIdAndName.length; i++) {
            if (customerIdAndName[i].customerId ==
                thirdsalescontrollerlist[index].primaryCustomer) {
              customers = customerIdAndName[i];
            }
          }
          for (int i = 0; i < thirdCustomerList.length; i++) {
            if (thirdCustomerList[i].customerId ==
                thirdsalescontrollerlist[index].customer) {
              customer3 = thirdCustomerList[i];
            }
          }
          for (int i = 0; i < secondaryCustomerIdAndName.length; i++) {
            if (secondaryCustomerIdAndName[i].customerId ==
                thirdsalescontrollerlist[index].secondaryCustomer) {
              customers2 = secondaryCustomerIdAndName[i];
            }
          }
          for (int i = 0; i < itemCodeType.length; i++) {
            if (itemCodeType[i].itemCode ==
                thirdsalescontrollerlist[index].items?.first.itemCode) {
              itemCode1= itemCodeType[i];
              print(itemCode1?.itemCode);
              update();
            }
          }
          if (thirdsalescontrollerlist[index].items != null) {
            List<Item> items = thirdsalescontrollerlist[index].items ?? [];
            for (int i = 0; i < items.length; i++) {
              Map<String, dynamic> filteredItem = {
                "item_code": items[i].itemCode,
                "qty": items[i].qty,
                "base_rate": items[i].baseNetRate
              };
              filteredOrderItems.add(filteredItem);
              print(filteredOrderItems);
            }
          }
          finalAmountController.text= thirdsalescontrollerlist[index].total.toString();
          quantityController.text=thirdsalescontrollerlist[index].totalQty.toString()??"";
          rateController.text=thirdsalescontrollerlist[index].roundingAdjustment.toString()??"";
          basicAmountController.text=thirdsalescontrollerlist[index].items?.first.basePriceListRate.toString()??"";
          print(thirdsalescontrollerlist[index].items?.first.name);
          print("The Length Of Item LIst${thirdsalescontrollerlist[index].items?.first.rate}");
          update();
        }
      } else {
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading1.value = false;
      update();
    }
  }

  List<ViewThirdCustomerModel> viewThirdCustomerList = [];

  Future<void> fetchThirdCustomers(int index) async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String apiUrl = ApiConfigs.BASE_URL + ApiEndPoints.viewThirdCustomer;
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    var filtersJson = {
      'is_third_customer': 1,
    };
    var queryParameters = {
      'fields': '["*"]',
      'filters': filtersJson,
    };
    print(apiUrl + queryParameters.toString());
    try {
      dio.options.headers = headers;
      print("Fetching data from: $apiUrl");
      print("Using token: $token");
      var response = await dio.get(apiUrl, queryParameters: queryParameters);
      if (response.statusCode == 200) {
        var jsonData = response.data["message"];
        if (jsonData != null && jsonData.containsKey('message')) {
          List<dynamic> customerData = jsonData['message'];
          viewThirdCustomerList = customerData
              .map((customer) => ViewThirdCustomerModel.fromJson(customer))
              .toList();
          print(
              "Data fetched successfully. First entry: ${viewThirdCustomerList.first.customer}");
          customerNameControler.text =
              viewThirdCustomerList[index].customer ?? "";
          shopAddressController.text =
              viewThirdCustomerList[index].customer ?? "";
          mobileNoController.text =
              viewThirdCustomerList[index].mobileNo ?? "";
          shopAddressController.text =
              viewThirdCustomerList[index].customer ?? "";
          thirdCustomer=viewThirdCustomerList[index].name?? "";
          print(viewThirdCustomerList[index].primaryCustomer.toString());
          for (int i = 0; i < customerIdAndName.length; i++) {
            if (customerIdAndName[i].customerId ==
                viewThirdCustomerList.first.primaryCustomer) {
              customers = customerIdAndName[i];
              primaryCustomer=customers?.customerId;
            }
          }

          for (int i = 0; i < secondaryCustomerIdAndName.length; i++) {
            if (secondaryCustomerIdAndName[i].customerId ==
                viewThirdCustomerList.first.secondaryCustomer) {
              customers2 = secondaryCustomerIdAndName[i];
              secondaryCustomer=customers2?.customerId;
            }
          }
          String base64Image = viewThirdCustomerList.first.image ?? "";
          if (base64Image.isNotEmpty) {
            List<int> bytes = base64Decode(base64Image);
            final directory = await getApplicationDocumentsDirectory();
            String filePath = '${directory.path}/image.jpg';
            attachment = File(filePath)
              ..writeAsBytesSync(bytes);
          }
          update();
          print("the secondary customer is ${secondaryCustomerIdAndName[0].customerId}");
        } else {
          print("No data available in the response.");
        }
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Failed to fetch data: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }



  Future<void> sendThirdCustomerEdit() async {
    final Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    String filePath = attachment?.path ?? "";
    Map<String, dynamic> customerData = {
      "customer_doctype": "Third Customer",
      "customer_id": thirdCustomer,
      "customer":customerNameControler.text.trim() ,
      "secondary_customer": secondaryCustomer,
      "primary_customer": primaryCustomer?.trim(),
      "mobile_no": mobileNoController.text,
      "shop_address": shopAddressController.text,
      "route": route,
      "image": base64EncodeFile(filePath),
    };
    print(customerData);
    try {
      var response = await dio.post(
        ApiConfigs.BASE_URL + ApiEndPoints.editThirdCustomer,
        options: Options(
          headers: headers,
        ),
        data: customerData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Customer Created SuccessFully");
        customerNameControler.clear();
        mobileNoController.clear();
        shopAddressController.clear();
        showToast("Third Customer Created Successfully");
        Get.back();
        Get.back();
        attachment = null;
      } else {
        print('Error: ${response.statusCode} - ${response.data}');
      }
    } on DioException catch (e) {
      print('Request failed: ${e.response?.statusCode}, ${e.response?.data}');
      showErrorToast(e.response?.data.toString());
    }
  }




  Future<void> postEditThirdSalesOrder() async {
    String token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String url = ApiConfigs.BASE_URL + ApiEndPoints.editThirdSalesOrder;
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy-MM-dd');
     String formattedDate = formatter.format(now);
    print(formattedDate);
    Dio dio = Dio();
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    print("function processing");
    final Map<String, dynamic> salesOrderData = {
        "sales_order": salesOrderId,
        "delivery_date": formattedDate,
        "primary_customer": primaryCustomer,
        "secondary_customer": secondaryCustomer,
        "third_customer": thirdCustomer,
        "items":filteredOrderItems
    };
    print(salesOrderData);
    try {
      var response = await dio.post(
          url,
          options: Options(
            headers: headers,
          ),
          data: salesOrderData
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        showToast('Sales order posted successfully');
        Get.back();
        Get.back();
        print('Sales order posted successfully');
      } else {
        print(
            'Failed to post sales order. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      print('Error occurred: ${e.response?.data ?? e.message}');
      showErrorToast('Error occurred: ${e.response?.data ?? e.message}');
    }
  }



}

void showErrorToast(String? message) {
  String finalMessage = message ?? "";
  String shortenedMessage = finalMessage.length > 200 ? finalMessage.substring(0, 200) : finalMessage;
  showToast(shortenedMessage);
}

void printLongMessage(String message) {
  // Splitting the message into chunks of max 800 characters
  final pattern = RegExp('.{1,800}'); // 800 is the max length per chunk
  for (final match in pattern.allMatches(message)) {
    print(match.group(0)); // Print each chunk of data
  }
}

