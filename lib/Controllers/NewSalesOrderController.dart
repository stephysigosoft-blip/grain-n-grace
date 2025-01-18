import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Model/ThirdSalesOrderModel.dart';
import 'package:grain_n_grace/Model/ViewThirdCustomerModel.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../Configs/ApiConfigs.dart';
import '../Model/TaxTemplateModel.dart';
import '../Model/TerritoryModel.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class NewThirdSalesOrderController extends GetxController {
  List<Customer> customerIdAndName = [];
  List<String> thirdCustomer = [];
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
  TaxTemplateData? taxTemplate;
  bool intialCallForTax = false;
  RxBool isLoading = false.obs;
  List<TaxTemplateData> totalTaxTemplateList = [];
  String distributorName = "";
  TextEditingController finalAmountController = TextEditingController();
  String itemCode = '';
  String itemName = '';
  Message1? data;
  String route = '';
  Customer? customers;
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
        element['tax_template'] == data["item_tax_template"].split(' ').first);
    if (taxTemplateData != null) {
      taxTemplateData.taxes.forEach((e) {
        if (!e.taxType.contains('INPUT') && isItemPresentInList == null) {
          Map<String, dynamic> taxdata = {
            "dont_recompute_tax": 0,
            "charge_type": "On Net Total",
            "account_head": "${e.taxType}",
            "description": "${e.taxType.split(' ').first}",
            "tax_template": data["item_tax_template"].split(' ').first,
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

  Future<void> postSalesOrder() async {
    var token = await getSavedObject("token");
    print(token);
    String url = ApiConfigs.BASE_URL + ApiEndPoints.createThirdSalesOrder;
    Dio dio = Dio();
    dio.options.headers["Authorization"] = "$token";
    final Map<String, dynamic> salesOrderData = {
      "delivery_date": "${selectedDate}",
      "customer": "${distributorName}",
      "is_third_so": 1,
      "cost_center": "test - GNG",
      "items": orderitems,
      "taxes": taxesitems
    };
    print(salesOrderData);
    try {
      var response = await dio.post(
        url,
        data: salesOrderData,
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
      handleStatusCode(e.response?.statusCode ?? 100);
      print('Error occurred: ${e.response?.data ?? e.message}');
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
      "route":route,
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
    }
  }

  final ImagePicker picker = ImagePicker();
  File? attachment;

  Future<void> getImageFromCamera(ImageSource media) async {
    var img = await picker.pickImage(source: media);
    if (img != null) {
      attachment = File(img.path);
      print('Picked image path: ${attachment?.path}');
      update();
    } else {
      print('No image selected.');
    }
  }

  void checkingValues() {
    if (customerNameControler.text.trim().isEmpty) {
      showToast("Customer Name Must Not be Empty");
    }
    if (mobileNoController.text.trim().isEmpty) {
      showToast("Mobile Number Name Must Not be Empty");
    }
    if (shopAddressController.text.trim().isEmpty) {
      showToast("Shop Address Must Not be Empty");
    } else {
      print("Creating Third Customer");
      createThirdCustomer();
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

  List<dynamic> thirdsalescontrollerlist = <ThirdSalesOrderModel>[];
  var isLoading1 = false.obs;

  Future<void> fetchThirdSalesData() async {
    var token = await getSavedObject("token");
    Dio dio = Dio();
    try {
      isLoading.value = true;
      var url = ApiConfigs.BASE_URL +
          ApiEndPoints.viewThirdSalesOrder +
          '?fields=["*"]';
      print(url);
      dio.options.headers["Authorization"] = "$token";
      var body = {
        "filters": [
          ["is_third_so", "=", 1]
        ]
      };
      var response = await dio.get(url);
      print("The Response Obtained From Backend Is  $response");
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = response.data;
        List<dynamic> dataList = responseData['data'];
        if (dataList.isNotEmpty) {
          thirdsalescontrollerlist.clear();
          thirdsalescontrollerlist.addAll(
            dataList
                .map((json) => ThirdSalesOrderModel.fromJson(json))
                .toList(),
          );
          for (int i = 0; i < customerIdAndName.length; i++) {
            if (customerIdAndName[i].customerName ==
                thirdsalescontrollerlist.first.primaryCustomer) {
              customers = customerIdAndName[i];
            }
          }

          print(thirdsalescontrollerlist.first.name);
        }
      } else {
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading1.value = false;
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
      'customer': 'Spring',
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
        if (response.data != null && response.data['data'] != null) {
          List<dynamic> data = response.data['data'];
          print("Raw data fetched: $data");
          if (data.isNotEmpty) {
            viewThirdCustomerList = data
                .map((json) => ViewThirdCustomerModel.fromJson(json))
                .toList();
            print(
                "Data fetched successfully. First entry: ${viewThirdCustomerList.first.primaryAddress}");
            customerNameControler.text =
                viewThirdCustomerList[index].customerName ?? "";
            shopAddressController.text =
                viewThirdCustomerList[index].primaryAddress ?? "";
            mobileNoController.text =
                viewThirdCustomerList[index].mobileNo ?? "";
            shopAddressController.text =
                viewThirdCustomerList[index].primaryAddress ?? "";
            print(viewThirdCustomerList[index].primaryCustomer.toString());
            for (int i = 0; i < customerIdAndName.length; i++) {
              if (customerIdAndName[i].customerName ==
                  viewThirdCustomerList.first.primaryCustomer) {
                customers = customerIdAndName[i];
              }
            }
            for (int i = 0; i < secondaryCustomerIdAndName2.length; i++) {
              if (secondaryCustomerIdAndName2[i] ==
                  viewThirdCustomerList.first.secondaryCustomer) {
                secondaryCustomer = secondaryCustomerIdAndName2[i];
              }
            }
          } else {
            print("No data available in the response.");
          }
        } else {
          print("Error: No 'data' field found in the response.");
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
}
