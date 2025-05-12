 import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/DistributorModel.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Model/ViewThirdCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ViewThirdCustomerController extends GetxController {
  List<Customer> customerIdAndName = [];
  List<String> itemNameList = [];
  List<Employee> employeeList = [];
  String distibutor_name ="";
  String distibutor_code ="";
  List<String> distributorsData = [];
  Customer? customers;
  int itemCount = 10;
  int startCount = 0;
  List<Message1> customerList = <Message1>[].obs;
  List<Customer> secondaryCustomerIdAndName = [];
  var isLoading= false.obs;
  List<String> customerNameList = [];
  List<String> distributorNameList = [];
  String customerId="";
  String primaryCustomer_name="";
  String secondaryCustomer_name="";
  String employee ="";
  String primaryCustomer ="";
  String secondaryCustomer ="";



  Future<void> getDistributors(String employee_Id) async {
    try {
      isLoading(true);
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Map<String, dynamic> queryParams = {
        "fields": jsonEncode(["customer_name", "name"]),
        "filters": '{"sales_person":"$employee_Id"}',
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
      if (response.data['message']['success']==true) {
        for (var message in requests.message.message) {
          if (message.customerName != null && message.customerName.isNotEmpty) {
            distributorsData.add(message.customerName);
          }
        }
        print("fetched list is: ${distributorsData}");
        print(distributorsData.runtimeType);
      } else if(response.data['message']['success']==false){
        print(response.data['message']['message']);
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
    }finally{
      isLoading(false);
      update();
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

    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    var filtersJson = {
      "primary_customer": "$primaryCustomer",
      "secondary_customer": "$secondaryCustomer",
      "owner": "$employee"
    };
    var queryParameters = {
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

          print(response.data);
          print(
              "Data fetched successfully. First entry: ${viewThirdCustomerList.first.creation}");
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






  Future<void> fetchSubordinateSalesPersons() async {
    var token = await getSavedObject("Basic");
    const url = 'https://gfiuat.frappe.cloud/api/method/grain_n_grace.grain_n_grace.api.generic.get_subordinate_sales_persons';
    final Dio _dio = Dio();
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
        var data = response.data;
        print('Data fetched successfully: $data');
      } else {
        print('Failed to fetch data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
    }
  }

}



