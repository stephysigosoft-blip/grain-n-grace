 import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Model/ViewThirdCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ViewThirdCustomerController extends GetxController {
  List<Customer> customerIdAndName = [];
  List<String> itemNameList = [];
  List<String> employeeList = [];
  String distibutor_name = '';
  String distibutor_code = '';
  Customer? customers;
  int itemCount = 10;
  int startCount = 0;
  List<Message1> customerList = <Message1>[].obs;
  List<String> secondaryCustomerIdAndName = [];
  var isLoading= false.obs;
  List<String> customerNameList = [];
  List<String> distributorNameList = [];
  String customerId="";


  Future<List<Customer>> getDistributors() async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","customer_name"]',
        "limit_page_length": "10000"
      });
      print(url);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData
            .map((e) =>
            customerList.add(Customer(
                customerId: e['name'], customerName: e['customer_name'])))
            .toList();
        customerIdAndName = customerList;
        distibutor_name = customerIdAndName.first.customerName;
        distibutor_code = customerIdAndName.first.customerId;
        customers = customerIdAndName.first;
        update();
        viewSecondaryCustomers();
      }
      return customerList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }

  viewSecondaryCustomers() async {
    customerList.clear();
    itemCount = 10;
    startCount = 0;
    try {
      // isLoading1(true);
      List<Message1> data = await viewSecondaryCustomersAPICall();
      if (data.isNotEmpty) {
        List<Message1> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        customerList.addAll(newSalesList);
        update();
      }
      print('array length:${customerList.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      // isLoading1(false);
    }
    return null;
  }

  viewSecondaryCustomersAPICall() async {
    try {
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";

      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSeondaryCustomer;
      print("ds name" + url);
      Dio dio = Dio();
      var body = {
        'filters':
        '{"customer": "$distibutor_name","limit":"$itemCount","start":"$startCount"}'
      };

      print("ds name" + body.toString());
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        ViewSecondaryCustomerModel result =
        ViewSecondaryCustomerModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view customer:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {}
    return null;
  }

  List<ViewThirdCustomerModel> viewThirdCustomerList = [];

  Future<void> fetchThirdCustomers() async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String apiUrl = ApiConfigs.BASE_URL + ApiEndPoints.viewThirdCustomer;
    // print()
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    String filtersJson = jsonEncode({
      'is_third_customer': 1,"customer":"$distibutor_name","owner":"$customerId"
    });
    var queryParameters = {
      'fields': '["*"]',
      'filters': filtersJson,
    };
    print(apiUrl+queryParameters.toString());
    try {
      dio.options.headers = headers;
      print("Fetching data from: $apiUrl");
      print("Using token: $token");
      var response = await dio.get(apiUrl,queryParameters: queryParameters);
      if (response.statusCode == 200) {
        if (response.data != null && response.data['data'] != null) {
          List<dynamic> data = response.data['data'];
          print("Raw data fetched: $data");
          if (data.isNotEmpty) {
            viewThirdCustomerList =
                data.map((json) => ViewThirdCustomerModel.fromJson(json))
                    .toList();
            print(
                "Data fetched successfully. First entry: ${viewThirdCustomerList
                    .first.creation}");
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
    }
    isLoading.value= false;
  }





  Future<void> fetchSubordinateSalesPersons() async {
    var token = await getSavedObject("Basic");
    const url = 'https://gfiuat.frappe.cloud/api/method/grain_n_grace.grain_n_grace.api.generic.get_subordinate_sales_persons';
    final Dio _dio = Dio();
    // Basic Auth credentials encoded in Base64
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));

    try {
      var response = await _dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );

      if (response.statusCode == 200) {
        // Process the data here
        var data = response.data;
        print('Data fetched successfully: $data');
        // You can now return the data or further process it.
      } else {
        print('Failed to fetch data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
    }
  }

}



