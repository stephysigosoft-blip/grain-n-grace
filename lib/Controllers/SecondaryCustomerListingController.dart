import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';


class SecondaryCustomerListingController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> distributorsData = <String>[].obs;
  List<Employee> employeeList = [];
  List<Message1> customerList = <Message1>[].obs;
  List<Customer> customerIdAndName = [];
  String customer = "";
  Customer? customers;
  String?customerId;

  String territory = '';
  String distibutor_name = '';
  String distibutor_code = '';

  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  RxBool isLoading1 = false.obs;
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getDistributors("");
  }

  Future<void> getDistributors(String employee_Id) async {
    try {
      isLoading(true);
      var token = await getSavedObject("Basic");
      print(token);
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
      print(response);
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
    }
  }


  viewSecondaryCustomersAPICall() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSeondaryCustomer;
      print("ds name"+url);
      Dio dio = Dio();
      var body = {
        'filters':
        '{"customer":"$distibutor_name","owner":"$customerId","limit":"$itemCount","start":"$startCount"}'
      };
      print("ds name"+ body.toString());
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print("the response from secondary customer is ${response.data}");
        ViewSecondaryCustomerModel result =
        ViewSecondaryCustomerModel.fromJson(response.data);
        // customerList = result.message;
        return result.message;
        if (response.statusCode == 200) {
        // for(int i =40;i<41;i++){
        //   customerList.add(requests.message[i]);
        // }
        isLoading(false);
        update();

      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view customer:${e.response!.data}');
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
  viewSecondaryCustomers() async {
    itemCount = 10;
    startCount = 0;
    try {
      isLoading1(true);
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
      isLoading1(false);
    }
    return null;
  }


}
