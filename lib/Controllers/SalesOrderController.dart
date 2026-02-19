import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/NewSalesOrderController.dart';
import 'package:grain_n_grace/Model/DistributorModel.dart';
import 'package:grain_n_grace/Model/LeaveApproverModel.dart';
import 'package:grain_n_grace/Model/SalesOrderIdModel.dart';
import 'package:grain_n_grace/Model/ViewSalesOrderModel.dart';
import 'package:grain_n_grace/Screens/SalarySlip/SalarySlip.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:saf/saf.dart';
import 'package:share_plus/share_plus.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/CustomerAdressModel.dart';
import '../Model/DailyConsolidationModel.dart';
import '../Model/LiveStocksModel.dart';
import '../Model/SecondarySalesOrderModel.dart';
import '../Model/TaxTemplateModel.dart';
import '../Model/ViewStockReturnModel.dart';
import '../Utils/Utils.dart';

class SalesOrderController extends GetxController {
  String? selectedCountryCode;
  String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String orderStatus = "";
  String filePath = '';
  String employeeName = '';
  String? selectedItem;
  TextEditingController idController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController itemNameController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController basicAmountController = TextEditingController();
  TextEditingController taxController = TextEditingController();
  TextEditingController finalAmountController = TextEditingController();
  TextEditingController schemeController = TextEditingController();
  TextEditingController customerIdController = TextEditingController();
  TextEditingController batchNumberController = TextEditingController();
  TextEditingController qualityIssueController = TextEditingController();
  TextEditingController skuController = TextEditingController();
  TextEditingController salePersonController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  List<Map<String, dynamic>> orderitems = [];
  List<Map<String, dynamic>> taxesitems = [];
  RxBool isLoading = false.obs;
  List<String> dropdownItems = [];

  String distributorName = "";
  String primary_Id = "";
  String deliveryStatus = "";
  String batchNo = "";
  String? brandName;
  List<SalesData> salesData = <SalesData>[].obs;

  String? employeeCode;
  String? whatsappFilePath;
  String? accountHead;

  List<LiveStockData> liveStockData = [];
  List<String> itemCodeList = [];
  List<Employee> employeeList = [];
  List<String> itemNameList = [];
  List<String> customerNameList = [];
  List<String> secondaryCustomerNameList = [];
  List<Customer> customerIdAndName = [];
  List<Customer> secondaryCustomerIdAndName = [];
  List<String> secondaryCustomerIdAndName2 = [];
  List<String> brandNames = [];
  List<String> salesOrderList = [];
  List<String> packageSizeList = [];
  String itemCode = '';
  double? packageSize;
  String itemName = '';
  String secondaryCustomer = "";
  String customer = "";
  String name = "";
  var filePath1 = ''.obs;
  var filePath2 = "".obs;
  List<SecondarySalesOrder> secondarySalesOrderList = <SecondarySalesOrder>[];

  List<StockReturn> stockReturnList = <StockReturn>[];

  List<DailyConsolidationData> dailyConsolidationList =
      <DailyConsolidationData>[];
  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  String tax = "";
  var loadMore = false.obs;
  TaxTemplateData? taxTemplate;
  List<TaxTemplateData> taxTemplateList = [];
  List<ItemData> itemNameType = [];
  List<ItemData> itemCodeType = [];
  List<TaxTemplateData> totalTaxTemplateList = [];
  bool intialCallForTax = false;
  bool downloadStatus = false;

  List<BatchData> batchNoList = [];

  @override
  void onInit() {
    super.onInit();
    LeaveApprover();
    getDistributors("");
  }

  @override
  void dispose() {
    dateController.dispose();
    itemNameController.dispose();
    quantityController.dispose();
    rateController.dispose();
    basicAmountController.dispose();
    taxController.dispose();
    finalAmountController.dispose();
    schemeController.dispose();
    customerIdController.dispose();
    batchNumberController.dispose();
    qualityIssueController.dispose();
    salePersonController.dispose();
    skuController.dispose();
    super.dispose();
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

  Future<void> getDistributors(String employee_Id) async {
    try {
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      print(token);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Map<String, dynamic> queryParams = {
        "fields": jsonEncode(["customer_name", "name"]),
        "filters":
            employee_Id.isNotEmpty ? '{"sales_person":"$employee_Id"}' : '{}',
      };
      print("Queery params is : $queryParams");
      final response = await dio.get(
        url,
        queryParameters: queryParams,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      DistributorModel requests = DistributorModel.fromJson(response.data);
      if (response.data['message']['success'] == true) {
        for (var message in requests.message.message) {
          if (message.customerName != null && message.customerName.isNotEmpty) {
            customerNameList.add(message.customerName);
          }
        }
        print("fetched list is: ${customerNameList}");
        print(customerNameList.runtimeType);
      } else if (response.data['message']['success'] == false) {
        print(response.data['message']['message']);
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      showErrorMessage(error);
    }
  }

  addItems() {
    Map<String, dynamic> data = {
      "item_code": "$itemCode",
      "item_name": "$itemName",
      "brand": "$brandName",
      "package_size": "$packageSize",
      "qty": "${quantityController.text.trim()}",
      "base_rate": "${rateController.text.trim()}",
      "base_amount": "${basicAmountController.text.trim()}",
      "item_tax_template": tax,
    };
    TaxTemplateData? taxTemplateData = getTaxTemplateFromItemName(tax);
    print(taxTemplateData?.taxTemplate ?? "NO");
    debugPrint("The Acccount head is ${taxTemplateData?.accountHead}");
    accountHead = taxTemplateData?.accountHead;
    final isItemPresentInList = taxesitems.firstWhereOrNull((element) =>
        element['tax_template'] == data["item_tax_template"].split(' ').first);
    if (taxTemplateData != null) {
      taxTemplateData.taxes.forEach((e) {
        if (!e.taxType.contains('INPUT') && isItemPresentInList == null) {
          Map<String, dynamic> taxdata = {
            "dont_recompute_tax": 0,
            "charge_type": "On Net Total",
            "account_head": e.taxType,
            "description": e.taxType.split(' ').first,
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

  getTaxAndItems({String taxItemCode = '', String limit = "50"}) async {
    print("taaxx");
    print(taxItemCode);
    try {
      var token = await getSavedObject("token");
      print(token);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.taxTemplate;
      log(url);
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
      print(body);
      print(url);
      print("Get tax Items Body $body");
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        taxTemplateList.clear();
        taxTemplate = null;
        tax = '';
        TaxTemplateModel result = TaxTemplateModel.fromJson(response.data);
        print(result.message.first.success);
        if (result.message.first.success == false &&
            result.message.first.error.isNotEmpty) {
          showToast(result.message.first.error.toString());
        }
        if (!intialCallForTax && result.message.isNotEmpty) {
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

  double getTotalTax(Map<String, dynamic> item, {bool isTaxOnly = false}) {
    double taxRate = getTaxFromTaxString(item['item_tax_template']) ?? 1;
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

  String getTaxRateString(List<Tax> tax) {
    String taxRateText = '';
    if (tax.isNotEmpty) {
      for (int i = 0; i < tax.length; i++) {
        taxRateText += '${tax[i].taxRate}';
        if (i < tax.length - 1) {
          taxRateText += ' + ';
        }
      }
      return taxRateText;
    }
    return '';
  }

  String getFinalAmount() {
    double totalAmount = 0;
    orderitems.forEach((element) {
      totalAmount = totalAmount + getTotalTax(element);
    });
    print('total amount ${totalAmount}');
    return totalAmount.toStringAsFixed(2);
  }

  createSaleOrderAPI() async {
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
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createSalesOrder;
      Dio dio = Dio();
      var totalTaxRate = getTaxRateAndCharges();
      orderitems.forEach((element) {
        element.remove('item_tax_template');
      });
      taxesitems.forEach((element) {
        element.remove('tax_template');
      });
      print(orderitems.toString());
      var body = jsonEncode({
        "delivery_date": "${selectedDate}",
        "customer": "${distributorName}",
        "items": orderitems,
        "taxes": taxesitems
      });
      dio.options.headers["Authorization"] = "$token";
      print(body);
      var response = await dio.post(url, data: body);
      if (response.statusCode == 200) {
        taxController.clear();
        dateController.clear();
        finalAmountController.clear();
        schemeController.clear();
        print(jsonEncode(response.data));
        showToast("Primary sales order created");
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data["exception"] ?? "Error occured");
        }
      }
      Get.back();
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  dropDownOnSave(String? value) {
    value = "";
  }

  viewSalesOrder() async {
    try {
      isLoading(true);
      List<SalesData> data = await viewSalesOrderAPICall();
      if (data.isNotEmpty) {
        salesData.addAll(data);
        update();
      }
      print('array length:${salesData.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          debugPrint(e.response!.data['exception'] ?? "Error occured");
          showToast(e.response!.data['exception'] ?? "Error occured");
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  Future<String?> getSalesPersonName() async {
    String name = '';
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSalesPersonName;
      Dio dio = Dio();
      print(url);
      var body = {'filters': '{"limit":10,"start":0}'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        if (response.data['message'].isNotEmpty) {
          name = response.data['message'][0]['name'];
        }
        return name;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception'] ?? "Error occured");
        }
      }
    }
    return name;
  }

  viewLiveStock() async {
    try {
      isLoading(true);
      List<LiveStockData> data = await viewLiveStockAPICall();
      if (data.isNotEmpty) {
        liveStockData.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on livestock:${e.response!.data}');
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  viewSalesOrderAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSalesOrder;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_name": "$distributorName", "status": "$deliveryStatus","owner": "$employeeName","limit":$itemCount,"start":$startCount}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      debugPrint("Filters $body");
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        ViewSalesOrderModel result =
            ViewSalesOrderModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception'] ?? "Error occured");
        }
      }
      throw Exception(error);
    }
  }

  viewLiveStockAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.liveStock;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "filters":
            '{"item_name": "$itemCode","limit":$itemCount,"start":$startCount}'
      });
      print(""""filters":
            '{"item_code": "$itemCode","limit":$itemCount,"start":$startCount}'""");
      if (response.statusCode == 200) {
        print(response.data);
        LiveStocksModel result = LiveStocksModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view live stock:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception'] ?? "Error occured");
        }
      }
      throw Exception(error);
    }
  }

  createSecondarySalesOrder() async {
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
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createSalesOrder;
      Dio dio = Dio();
      if (orderitems.isNotEmpty) {
        for (var item in orderitems) {
          item.remove("brand"); // Remove "brand" key from each map
        }
      }
      var body = jsonEncode({
        "delivery_date": "${selectedDate}",
        "customer": "${distributorName}",
        'secondary_customer': "${secondaryCustomer}",
        "secondary_sales_order": "1",
        "items": orderitems,
        "taxes": taxesitems
      });
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        print(response.data);
        taxController.clear();
        dateController.clear();
        finalAmountController.clear();
        schemeController.clear();
        showToast("Secondary sales order created");
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      Get.back();
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  editPrimarySalesOrder({String name1 = ''}) async {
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
      var token = await getSavedObject("token") ?? "";
      var url;
      // if (name.isEmpty) {
      url = ApiConfigs.BASE_URL +
          "method/grain_n_grace.grain_n_grace.api.order.edit_sales_order";
      // } else {
      //   url = ApiConfigs.BASE_URL + '${ApiEndPoints.createSalesOrder}/$name';
      // }
      Dio dio = Dio();
      var body = jsonEncode({
        "sales_order": "$name1",
        "delivery_date": "${selectedDate}",
        "customer": "${customer}",
        "secondary_sales_order": "0",
        "items": orderitems,
        "base_grand_total": "${finalAmountController.text.trim()}"
      });
      print(body);
      dio.options.headers["Authorization"] = "$token";
      print(url);
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        print(response.data);
        orderitems.clear();
        taxController.clear();
        dateController.clear();
        finalAmountController.clear();
        schemeController.clear();
        showToast("primary sales order edited");
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showErrorToast(e.response?.data.toString());
        }
      }
      Get.back();
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  editSecondarySalesOrder({String name = ''}) async {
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
      var token = await getSavedObject("token") ?? "";
      var url;
      if (name.isEmpty) {
        url = ApiConfigs.BASE_URL + ApiEndPoints.createSalesOrder;
      } else {
        url = ApiConfigs.BASE_URL + '${ApiEndPoints.createSalesOrder}/$name';
      }
      Dio dio = Dio();
      var body = jsonEncode({
        "naming_series": "SSO-",
        "delivery_date": "${selectedDate}",
        "customer": "${customer}",
        "secondary_customer": "${secondaryCustomer}",
        "secondary_sales_order": "1",
        "items": orderitems,
        "base_grand_total": "${finalAmountController.text.trim()}"
      });
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.put(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        print(response.data);
        taxController.clear();
        dateController.clear();
        finalAmountController.clear();
        schemeController.clear();
        showToast("Sales order edited successfully");
        viewSecondarySalesOrder();
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      Get.back();
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  Future<List<SecondarySalesOrder>> viewSecondarySalesOrderAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSecondarySalesOrder;
      Dio dio = Dio();
      var body = {
        'filters': jsonEncode({
          "customer_name": customer,
          "secondary_customer": secondaryCustomer,
          "owner": employeeName,
          "item_name": itemName,
          "limit": itemCount,
          "start": startCount
        })
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        SecondarySalesOrderModel result =
            SecondarySalesOrderModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    }
    return <SecondarySalesOrder>[];
  }

  viewSecondarySalesOrder() async {
    try {
      isLoading(true);
      secondarySalesOrderList.clear();
      List<SecondarySalesOrder> data = await viewSecondarySalesOrderAPICall();
      if (data.isNotEmpty) {
        List<SecondarySalesOrder> newList = [];
        for (var e in data) {
          newList.add(e);
        }
        secondarySalesOrderList.addAll(newList);
        update();
      }
      print('array length:${secondarySalesOrderList.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  viewStockReturns() async {
    try {
      isLoading(true);
      update();
      stockReturnList.clear();
      List<StockReturn> data = await viewStockReturnsAPICall();
      if (data.isNotEmpty) {
        stockReturnList.addAll(data);
        update();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on livestock:${e.response!.data}');
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
      update();
    }
    return null;
  }

  viewStockReturnsAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewStockReturn;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "filters":
            '{"customer_name": "$customer","limit":$itemCount,"start":$startCount}'
      });
      if (response.statusCode == 200) {
        print(response.data);
        print(response.data.runtimeType);
        ViewStockReturnModel result =
            ViewStockReturnModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view  stock return:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    }
    return [];
  }

  viewDailyConsolidationAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewDailyConsolidation;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "filters":
            '{"customer":"$customer","limit":$itemCount,"start":$startCount}'
      });
      print('{"customer":"$customer","limit":$itemCount,"start":$startCount}');
      if (response.statusCode == 200) {
        print(response.data);
        DailyConsolidationModel result =
            DailyConsolidationModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view daily consolidation:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    }
  }

  viewDailyConsolidation() async {
    try {
      isLoading(true);
      update();
      List<DailyConsolidationData> data = await viewDailyConsolidationAPICall();
      if (data.isNotEmpty) {
        dailyConsolidationList.addAll(data);
      }
      update();
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on livestock:${e.response!.data}');
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
      update();
    }
    return null;
  }

  editDailyConsolidation({String naming = ""}) async {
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
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL +
          '${ApiEndPoints.editDailyConsolidation}${naming.isEmpty ? "" : "/$naming"}';
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.put(url, data: {
        "filters":
            '{"customer":"${distributorName}","consolidation_child":[{"customer":"${distributorName}","end_customer":"${secondaryCustomer}","item_name":"${itemName}","quantity":"${quantityController.text.trim()}"}]}'
      });
      if (response.statusCode == 200) {
        print(response.data);
        dailyConsolidationList.clear();
        await viewDailyConsolidation();
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view live stock:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      Get.back();
    }
  }

  createStockReturnAPI(
      {required String date, required String manufactureDate}) async {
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
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.stockReturns;
      Dio dio = Dio();
      var body = jsonEncode({
        // "customer": "$customer",
        // "sales_person": "${salePersonController.text.trim()}",
        // "customer_name": "$distributorName",
        // "posting_date": "$date",
        // "is_return": 1,
        // "items": [
        //   {
        //     "item_code": "$itemCode",
        //     "item_name": "$itemName",
        //     "qty": "${quantityController.text.trim()}",
        //     "batch_no": "${batchNumberController.text.trim()}",
        //     "manufacturing_date": "$manufactureDate",
        //     "description": "${qualityIssueController.text.trim()}",
        //     "uom": "${skuController.text.trim()}"
        //   }
        // ]
        "sales_person_name": "${salePersonController.text.trim()}",
        "customer_id": "$customer",
        "date": "$date",
        "item_name": "$itemCode",
        "item_quantity": "${quantityController.text.trim()}",
        "manufacturing_date": "$manufactureDate",
        "batch_no": "${batchNumberController.text.trim()}",
        "sku": "${skuController.text.trim()}",
        "quality_issue": "${qualityIssueController.text.trim()}"
      });
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      if (response.statusCode == 200) {
        print(response.data);
        showToast("New Stocks Returns added");
        Get.back();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  editStockReturnAPI(
      {required String namingSeires, required String manufactureDate}) async {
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
      var token = await getSavedObject("token") ?? "";
      var url =
          ApiConfigs.BASE_URL + '${ApiEndPoints.stockReturns}/$namingSeires';
      Dio dio = Dio();
      var body = jsonEncode({
        "item_name": "$itemCode",
        "item_quantity": "${quantityController.text}",
        "manufacturing_date": "$manufactureDate",
        "quality_issue": "${qualityIssueController.text}"
      });
      print(body);
      print(url);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.put(url, data: body);
      if (response.statusCode == 200) {
        showToast("Stocks Returns Edited");
        Get.back();
        viewStockReturns();
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      print(error.toString());
      throw Exception(error);
    } finally {
      Get.back();
    }
    return null;
  }

  getSalesOrderList() async {
    try {
      var token = await getSavedObject("token");
      print(token);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSalesOrders;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url);
      if (response.statusCode == 200) {
        print(jsonEncode(response.data));
        response.data['message']['sales_orders']
            .map((e) => salesOrderList.add(e))
            .toList();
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

  Future<Directory?> getDownloadsDirectory() async {
    if (Platform.isAndroid) {
      return Directory('/storage/emulated/0/Download');
    } else {
      return await getExternalStorageDirectory();
    }
  }

  Saf saf = Saf('/Download/');
  List<String>? paths = [];

  PdfDownloadProvider() {
    loadPath();
  }

  // updatePath() async {
  //   Permission.storage.request();
  //   bool? isGranted = await saf.getDirectoryPermission(isDynamic: true);
  //   if (isGranted != null && isGranted) {
  //     paths?.clear();
  //     paths = await Saf.getPersistedPermissionDirectories();
  //     if (paths?.isNotEmpty ?? false) {
  //       showToast("wokless");
  //       // notifyListeners();
  //     }
  //   }
  // }

  bool fileExists(String filePath) {
    final file = File(filePath);
    return file.existsSync();
  }

  loadPath() async {
    paths?.clear();
    paths = await Saf.getPersistedPermissionDirectories();
    if (paths?.isNotEmpty ?? false) {
      return paths?.first ?? "n/a";
    }
  }

  Future<void> requestPermission() async {
    Permission.storage.request();
    bool? isGranted = await saf.getDirectoryPermission(isDynamic: true);
    if (isGranted != null && isGranted) {
    } else {
      throw 'Failed to get the permission';
    }
  }

  Future<void> downloadPdf(String url, String fileName, Pdfmethods type) async {
    showDialog(
      context: Get.context!,
      builder: (context) {
        return Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.all(10),
            width: 50,
            height: 50,
            child: CircularProgressIndicator(),
          ),
        );
      },
      barrierDismissible: false,
    );
    try {
      var token = await getSavedObject("token");

      var permission = await Saf.getPersistedPermissionDirectories();
      if (permission?.isEmpty ?? true) {
        await requestPermission();
      }
      permission = await Saf.getPersistedPermissionDirectories();
      String savePath = '/storage/emulated/0/${permission!.first}/$fileName';
      if (fileExists(savePath)) {
        print("path${savePath}");
        showToast("Already downloaded to $savePath");
        if (type == Pdfmethods.share) {
          onSharePDFFile(Get.context!, savePath);
          return;
        }
      } else {
        Dio dio = Dio();
        dio.options.headers["Authorization"] = token;
        await dio.download(url, savePath, onReceiveProgress: (received, total) {
          if (total != -1) {
            double progress = received / total * 100;
            print("Download progress: ${progress.toStringAsFixed(0)}%");
            if (progress == 100) {
              showToast("Download complete!");
            }
          }
        });

        // if (fileExists(savePath)) {
        //   showToast("File successfully downloaded");
        // } else {
        //   showToast("Download completed, but file does not exist!");
        // }
        return;
      }
    } catch (e) {
      showToast("Download failed: $e");
    } finally {
      Get.back();
    }
  }

  var isReady = true.obs;

  Future<void> fetchingProformaInvoice(String orderId) async {
    isReady.value = false;
    Dio dio = Dio();
    filePath1.value = "";
    var token = await getSavedObject("Basic");
    String basicAuth = base64Encode(utf8.encode(token));
    print('Basic Auth: $basicAuth');
    print(orderId);
    print(token);
    try {
      var url = ApiConfigs.BASE_URL + ApiEndPoints.performaInvoice;
      ;
      print('API URL: $url');
      dio.options.headers["Authorization"] = "Basic $basicAuth";
      print('Token: $token');
      var response = await dio.get(
        url,
        queryParameters: {"docname": orderId},
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );
      if (response.statusCode == 200) {
        final bytes = response.data;
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/data.pdf');
        await file.writeAsBytes(bytes, flush: true);
        filePath1.value = file.path;
        whatsappFilePath = file.path;
        print('PDF saved successfully at ${file.path}');
      } else {
        showToast('Error: ${response.statusCode}');
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      showErrorToast(' Error: $e');
      print('Error: $e');
    } finally {
      isReady.value = true;
      update();
    }
  }

  Future<void> downloadProformaInvoice(String orderId) async {
    try {
      if (!(await requestStoragePermission())) {
        showToast('Permission denied');
        return;
      }
      Dio dio = Dio();
      String url = ApiConfigs.BASE_URL + ApiEndPoints.performaInvoice;
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      Map<String, dynamic> queryParams = {"docname": orderId};
      var response = await dio.post(
        url,
        data: queryParams,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Authorization': basicAuth,
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        Directory directory;
        String folderPath;
        if (Platform.isAndroid) {
          directory = (await getExternalStorageDirectory())!;
          folderPath = '${directory.path}/Download';
          directory = Directory(folderPath);
        } else {
          directory = await getApplicationDocumentsDirectory();
        }
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
        String fileName = 'proforma_invoice_$orderId.pdf';
        String filePath = '${directory.path}/$fileName';
        final File file = File(filePath);
        await file.writeAsBytes(response.data);

        if (Platform.isAndroid) {
          await FlutterDownloader.enqueue(
            url: "$url?docname=$orderId",
            savedDir: directory.path,
            fileName: fileName,
            showNotification: true,
            openFileFromNotification: true,
            headers: {
              'Authorization': basicAuth,
              'Content-Type': 'application/json',
            },
          );
        }
        if (await file.exists()) {
          OpenFilex.open(filePath);
        } else {
          showToast("File not found.");
        }
        showToast('PDF saved to: $filePath');
        print('File saved at: $filePath');
      } else {
        showToast('Error downloading PDF: ${response.statusCode}');
      }
    } catch (e) {
      print("Download error: $e");
      showToast('Download failed: $e');
    } finally {
      update();
    }
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.request();
      if (status.isGranted) {
        return true;
      }
      if (await Permission.storage.isPermanentlyDenied) {
        var manageStatus = await Permission.manageExternalStorage.request();
        return manageStatus.isGranted;
      }
    }
    return true;
  }

  // Future<bool> requestStoragePermission() async {
  //   if (!Platform.isAndroid) return true;
  //   if (await Permission.storage.isGranted) {
  //     return true;
  //   }
  //   var storageStatus = await Permission.storage.request();
  //   if (storageStatus.isGranted) {
  //     return true;
  //   }
  //   if (await Permission.storage.isPermanentlyDenied ||
  //       await Permission.manageExternalStorage.isDenied) {
  //     var manageStatus = await Permission.manageExternalStorage.request();
  //     return manageStatus.isGranted;
  //   }
  //
  //   return false;
  // }

  Future<void> pickYear(BuildContext context) async {
    DateTime? date = await showYearPicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: 'Select Year',
    );
    if (date != null) {
      String selectedYear = DateFormat('yyyy').format(date);
      yearController.text = selectedYear;
      dateController.text = DateFormat('dd MMM yyyy').format(date);
    }
  }

  Future<DateTime?> showYearPicker({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    String? helpText,
  }) async {
    DateTime? selectedYear;
    await showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(helpText ?? 'Select Year'),
          content: SizedBox(
            height: 250,
            width: 300,
            child: YearPicker(
              firstDate: firstDate,
              lastDate: lastDate,
              initialDate: initialDate,
              selectedDate: initialDate,
              onChanged: (DateTime dateTime) {
                selectedYear = dateTime;
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
    return selectedYear;
  }

  Future<DateTime?> showMonthPicker({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    String? helpText,
  }) async {
    DateTime? selectedMonth;
    await showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(helpText ?? 'Select Month'),
          content: SizedBox(
            height: 250,
            width: 300,
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2,
              ),
              itemCount: 12, // 12 months in a year
              itemBuilder: (context, index) {
                String monthName =
                    DateFormat.MMMM().format(DateTime(0, index + 1));
                return ElevatedButton(
                  onPressed: () {
                    selectedMonth = DateTime(initialDate.year, index + 1);
                    Navigator.pop(context);
                  },
                  child: Text(monthName),
                );
              },
            ),
          ),
        );
      },
    );
    return selectedMonth;
  }

  Future<void> pickMonth(BuildContext context) async {
    DateTime? date = await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: 'Select Month',
    );
    if (date != null) {
      monthController.text = DateFormat('MMMM').format(date);
    }
  }

  var isReady2 = true.obs;

  Future<void> fetchingSalarySlip() async {
    isReady2.value = false;
    var token = await getSavedObject("Basic");
    print(token);
    filePath2.value = "";
    debugPrint(employeeCode);
    Map<String, dynamic> body = {
      "employee_id": employeeCode,
      "month": monthController.text,
      "year": yearController.text
    };
    debugPrint(body.toString());
    Dio dio = Dio();
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String url = ApiConfigs.BASE_URL + ApiEndPoints.getSalarySlip;
    try {
      var response = await dio.post(
        url,
        data: jsonEncode(body),
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Authorization': basicAuth,
            'Content-Type': 'application/json',
          },
        ),
      );
      debugPrint(response.statusCode.toString());
      if (response.statusCode == 200) {
        final bytes = response.data;
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/data.pdf');
        await file.writeAsBytes(bytes, flush: true);
        filePath2.value = file.path;
        whatsappFilePath = file.path;
        print('PDF saved successfully at ${file.path}');
      } else {
        showErrorToast("Cant Fetch${response.statusCode}");
        print('Failed to send data. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      print(e.response?.statusCode);
      if (e.response?.statusCode == 417) {
        showErrorToast(e.message);
      }
    } finally {
      isReady2.value = true;
      update();
    }
  }

  List<String> customerAddresses = [];

  Future<void> fetchCustomerAddress() async {
    final Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
    };
    Map<String, dynamic> data = {
      'customer': '$distributorName',
    };
    try {
      customerAddresses.clear();
      var response = await dio.post(
        ApiConfigs.BASE_URL + ApiEndPoints.getCustomerAddress,
        options: Options(
          headers: headers,
        ),
        data: data,
      );
      print("The response is $response");
      if (response.data['message']['success'] == true) {
        var jsonData = response.data['message'];
        CustomerAddressModel customerAddressModel =
            CustomerAddressModel.fromJson(jsonData);
        if (customerAddressModel.addresses != null) {
          customerAddresses.addAll(customerAddressModel.addresses!);
        }
        print('Customer addresses: $customerAddresses');
      } else if (response.data['message']['success'] == false) {
        showToast(response.data['message']['adresses']);
      }
    } on DioException catch (e) {
      print('Request failed: ${e.response?.statusCode}, ${e.response?.data}');
    }
  }

  Future<void> downloadSalarySlip() async {
    try {
      if (!(await requestStoragePermission())) {
        showToast('Permission denied');
        return;
      }
      Dio dio = Dio();
      String url = ApiConfigs.BASE_URL + ApiEndPoints.getSalarySlip;
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      Map<String, dynamic> queryParams = {
        "employee_id": employeeCode,
        "month": monthController.text,
        "year": yearController.text,
      };
      String fullUrl =
          Uri.parse(url).replace(queryParameters: queryParams).toString();
      var response = await dio.get(
        fullUrl,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Authorization': basicAuth,
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        Directory directory;
        if (Platform.isAndroid) {
          directory = Directory('/storage/emulated/0/Download');
        } else {
          directory = await getApplicationDocumentsDirectory();
        }
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
        String fileName =
            'salary_slip_${employeeCode}_${monthController.text}_${yearController.text}.pdf';
        String filePath = '${directory.path}/$fileName';
        final File file = File(filePath);
        await file.writeAsBytes(response.data);
        if (Platform.isAndroid) {
          await FlutterDownloader.enqueue(
            url: fullUrl,
            savedDir: directory.path,
            fileName: fileName,
            showNotification: true,
            openFileFromNotification: true,
            headers: {
              'Authorization': basicAuth,
              'Content-Type': 'application/json',
            },
          );
        }
        if (await file.exists()) {
          OpenFilex.open(filePath);
          showToast('PDF saved to: $filePath');
        } else {
          showToast('File not found after saving.');
        }
        print('File saved at: $filePath');
      } else {
        print('Failed to download salary slip: ${response.statusCode}');
        showToast('Error downloading PDF: ${response.statusCode}');
      }
    } catch (e) {
      print("Error occurred while downloading PDF: $e");
      showToast('Download failed: $e');
    } finally {
      update();
    }
  }

  Future<List<String>> getSalesOrderId() async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.salesOrderId;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    try {
      var response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      if (response.statusCode == 200) {
        print('Success: ${response.data}');
        Map<String, dynamic> jsonData = response.data['message'];
        SalesOrderIds salesResponse =
            SalesOrderIds.fromJson({'message': jsonData});
        List<String> salesOrders = salesResponse.message?.salesOrders ?? [];
        print("Sales Orders: $salesOrders");
        return salesOrders;
      } else {
        print('Error: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Failed to fetch data: $e');
      return [];
    }
  }

  LeaveApproverModel? leaveApproverModel;

  LeaveApprover() async {
    try {
      var token = await getSavedObject("token");
      var empid = await getSavedObject("employeeCode");
      print(empid);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.LeaveApprover;
      Dio dio = Dio();
      var body = {
        "filters": '{"user_id": "${empid}","limit":"15","start":"0"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(response.data);
      if (response.statusCode == 200) {
        print(response.data);
        LeaveApproverModel res = LeaveApproverModel.fromJson(response.data);
        leaveApproverModel = LeaveApproverModel(message: res.message);
        if (leaveApproverModel?.message != null) {
          employeeCode = leaveApproverModel?.message.first.employee;
        }
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      ;
    }
    return null;
  }
}
