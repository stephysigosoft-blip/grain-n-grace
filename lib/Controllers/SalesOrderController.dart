import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/NewSalesOrderModel.dart';
import 'package:grain_n_grace/Model/ViewSalesOrderModel.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/LiveStocksModel.dart';
import '../Utils/Utils.dart';

class SalesOrderController extends GetxController {
  String? selectedCountryCode;
  String selectedDate = '';
  String orderStatus = "";
  TextEditingController dateController = TextEditingController();
  TextEditingController distributorController = TextEditingController();
  TextEditingController itemCodeController = TextEditingController();
  TextEditingController itemNameController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController basicAmountController = TextEditingController();
  TextEditingController taxController = TextEditingController();
  TextEditingController finalAmountController = TextEditingController();
  TextEditingController schemeController = TextEditingController();
  List<Map<String, dynamic>> items = [];
  RxBool isLoading = false.obs;

  String distributorName = "GNGR0073";
  String deliveryStatus = "";

  List<SalesData> salesData = <SalesData>[].obs;

  List<LiveStockData> liveStockData = [];
  List<String> itemCodeList = [];
  List<String> customerNameList = [];

  String itemCode = "";

  Future<void> selectDatePicker(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 0)),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      //2023-03-06
      selectedDate = DateFormat('yyyy-MM-dd').format(date);
      dateController.text = DateFormat('dd MMM yyyy').format(date);
    }
  }

  addItems() {
    Map<String, dynamic> data = {
      "item_code": itemCodeController.text.trim(),
      "item_name": itemNameController.text.trim(),
      "qty": quantityController.text.trim(),
      "rate": "\$ ${rateController.text.trim()}",
      "amount": "\$ ${basicAmountController.text.trim()}"
    };
    items.add(data);
    itemCodeController.clear();
    itemNameController.clear();
    quantityController.clear();
    rateController.clear();
    basicAmountController.clear();
  }

  createSaleOrderAPI() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.createSalesOrder;
      Dio dio = Dio();
      var body = {
        {
          // "naming_series": "SAL-ORD-.YYYY.-",
          // "delivery_date": selectedDate,
          // "customer": "GNGE0004",
          // "secondary_sales_order": "0",
          // "currency": "USD",
          // "conversion_rate": "81.788622",
          // "set_warehouse": "All Warehouses - GGFM",
          // "cost_center": "CC - K Elangovan - GGFM",
          // "items": jsonEncode(items),
          // "total_taxes_and_charges": "\$ ${taxController.text.trim()}",
          // "grand_total": "\$ ${finalAmountController.text.trim()}",
          // "order_type": schemeController.text.trim(),
          "delivery_date": selectedDate,
          "customer": "GNGE0004",
          "secondary_sales_order": "0",
          "items": jsonEncode(items),
          "total_taxes_and_charges": "\$ ${taxController.text.trim()}",
          "grand_total": "\$ ${finalAmountController.text.trim()}",
        }
      };
      dio.options.headers["Authorization"] = "Bearer $token";
      dio.options.headers['Content-Type'] = 'application/json';
      dio.options.headers["Accept"] = 'application/json';
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        taxController.clear();
        dateController.clear();
        finalAmountController.clear();
        schemeController.clear();
        NewSalesOrder requests = NewSalesOrder.fromJson(response.data);
        Get.back();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response!.data);
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  dropDownOnSave(String? value) {
    value = "";
  }

  viewSalesOrder() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSalesOrder;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer": "Manoj Traders", "status": "$deliveryStatus"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        salesData.clear();
        int i = 0;
        List<dynamic> data = response.data['message'];
        for (var e in data) {
          i += 1;
          if (i < 5) {
            SalesData sales = SalesData(
                amount: e['amount'],
                customer: e['customer'],
                customerName: e['customer_name'],
                itemCode: e['item_code'],
                itemName: e['item_name'],
                name: e['name'],
                qty: e['qty'],
                rate: e['rate'],
                status: e['status']);
            salesData.add(sales);
          }
        }
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  viewLiveStock() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.liveStock;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio
          .get(url, queryParameters: {"filters": '{"item_code": "$itemCode"}'});
      if (response.statusCode == 200) {
        LiveStocksModel data = LiveStocksModel.fromJson(response.data);
        liveStockData.clear();
        data.message.map((e) => liveStockData.add(e)).toList();
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on livestock:${e.response!.data}');
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }
}
