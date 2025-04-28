import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';

import '../Model/ViewPrimaryCustomerModel.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerListingController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> territoryData = <String>[].obs;
  List<String> distributorsData = [];
  List<Employee> employeeList =[];
  List<Message> customerList = <Message>[].obs;
  String?customerId;

  String territory = '';
  String distibutor_name = '';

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
    }
    finally{
      getTerritoryData();
    }
  }

  Future<void> getTerritoryData() async {
    try {
      isLoading(true);

      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getTerritory;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "10000"});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          territoryData.add(requests.data.elementAt(i).name);
        }
        territory = territoryData.first;
        update();
        viewPrimaryCustomers();
        // viewPrimaryCustomersAPICall();
        isLoading(false);
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      // showErrorMessage(error);
    }
  }

  viewPrimaryCustomersAPICall() async {
    try {
      isLoading(true);
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";
      print(distibutor_name + " " + territory);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewPrimaryCustomer;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_name":"$distibutor_name", "territory":"$territory","owner":"$customerId","limit":"$itemCount","start":"$startCount"}'
      };
      print("response "+body.toString());
      // var body = {
      //   'filters': '{"customer_name": "","territory": ""}'
      // };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        ViewPrimaryCustomerModel result =
            ViewPrimaryCustomerModel.fromJson(response.data);
        // customerList = result.message;
        print("JII"+response.data.toString());
        // for(int i =40;i<41;i++){
        //   customerList.add(requests.message[i]);
        // }
        isLoading(false);
        // update();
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
    } finally {
      isLoading(false);
    }
    return null;
  }
  viewPrimaryCustomers() async {
    customerList.clear();
    itemCount = 10;
    startCount = 0;
    try {
      isLoading1(true);
      List<Message> data = await viewPrimaryCustomersAPICall();
      if (data.isNotEmpty) {
        List<Message> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        customerList.addAll(newSalesList);

      }
      update();
      print('array lengths:${customerList.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view customer:${e.response!.data}');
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
