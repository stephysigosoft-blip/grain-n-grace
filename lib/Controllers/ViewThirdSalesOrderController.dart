import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/DistributorModel.dart';
import 'package:grain_n_grace/Model/ThirdSalesOrderModel.dart';
import '../Configs/ApiConfigs.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ViewThirdSalesOrderController extends GetxController {
  List<Customer> customerIdAndName = [];
  List<String> itemNameList = [];
  List<Employee> employeeList = [];
  String distibutor_name = '';
  String distibutor_code = '';
  Customer? customers;
  String employee = '';
  String primaryCustomerName = '';
  String primaryCustomerId = "";
  String thirdCustomername = "";
  String secondaryCustomerName = '';
  String itemName = '';
  List<String> customerNameList = [];
  List<Customer> thirdCustomerNameList = [];
  List<String> itemList = [];
  int itemCount = 10;
  int startCount = 0;
  List<Message1> customerList = <Message1>[].obs;
  List<Customer> secondaryCustomerIdAndName = [];
  List<String> secondaryCustomerIdAndName2 = [];
  String? employee_Id;

  // Future<void> getDistributors(String employee_Id) async {
  //   try {
  //     isLoading(true);
  //     var token = await getSavedObject("Basic");
  //     String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
  //     var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
  //     Dio dio = new Dio();
  //     dio.options.headers["Authorization"] = "$token";
  //     print(url);
  //     Map<String, dynamic> queryParams = {
  //       "fields": ["customer_name"],
  //       "filters": '{"sales_person":"$employee_Id"}',
  //     };
  //     print("Queery params is : $queryParams");
  //     final response = await dio.get(
  //       url,
  //       queryParameters: queryParams,
  //       options: Options(
  //         headers: {
  //           'Authorization': basicAuth,
  //         },
  //       ),
  //     );
  //     DistributorModel requests = DistributorModel.fromJson(response.data);
  //     if (response.statusCode == 200) {
  //       for (var message in requests.message.message) {
  //         distributorsData.add(message.customerName);
  //       }
  //       print("fetched list is: ${distributorsData}");
  //       print(distributorsData.runtimeType);
  //       distibutor_name = distributorsData.first;
  //     } else {
  //       isLoading(false);
  //     }
  //     // return requests;
  //   } catch (error) {
  //     isLoading(false);
  //     showErrorMessage(error);
  //   }
  // }

  List<ThirdSalesOrderModel> thirdsalescontrollerlist =
      <ThirdSalesOrderModel>[];
  var isLoading = false.obs;
  Future<void> fetchThirdSalesData() async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    print(token);
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Map<String, dynamic> headers = {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
    var filtersJson = {
      "owner": employee.isNotEmpty ? employee : "",
      "primary_customer":
          primaryCustomerName.isNotEmpty ? primaryCustomerName : "",
      "secondary_customer":
          secondaryCustomerName.isNotEmpty ? secondaryCustomerName : "",
      "third_customer": thirdCustomername.isNotEmpty ? thirdCustomername : "",
      "item_name": itemName.isNotEmpty ? itemName : ""
    };
    try {
      isLoading.value = true;
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewThirdSalesOrder;
      print(url);
      dio.options.headers = headers;
      var response = await dio.get(url, queryParameters: filtersJson);
      print("The filter passed $filtersJson");
      print("The Response Obtained From Backend Is  $response");
      if (response.data['message']["success"] == "True") {
        Map<String, dynamic> responseData = response.data;
        List<dynamic> dataList = responseData['message']['message'];
        if (dataList.isNotEmpty) {
          thirdsalescontrollerlist.clear();
          thirdsalescontrollerlist.addAll(
            dataList
                .map((json) => ThirdSalesOrderModel.fromJson(json))
                .toList(),
          );
          print(thirdsalescontrollerlist.first.name);
        }
      } else if (response.data['message']["success"] == "False") {
        showToast(response.data['message']["message"]);
      }
    } catch (e) {
      print('Error: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }
}
