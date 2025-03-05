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
  List<Customer> employeeList = [];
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
    getDistributors();
  }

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
            .map((e) => customerList.add(Customer(
            customerId: e['name'], customerName: e['customer_name'])))
            .toList();
        customerIdAndName = customerList;
        // distibutor_name = customerIdAndName.first.customerName;
        distibutor_code = customerIdAndName.first.customerId;
        customers = customerIdAndName.first;
        update();
        // viewSecondaryCustomers();
      }
      return customerList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }
  // Future<List<String>> getDistributors1() async {
  //   List<String> customerList = [];
  //   try {
  //     var token = await getSavedObject("token");
  //     var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
  //     Dio dio = Dio();
  //     dio.options.headers["Authorization"] = "$token";
  //     var response = await dio.get(url,
  //         queryParameters: {"fields": '["name"]', "limit_page_length": "10000"});
  //     print(response.data);
  //     List<dynamic> jsonData = response.data['data'];
  //     if (response.statusCode == 200) {
  //       customerList.clear();
  //       jsonData.map((e) => customerList.add(e['name'])).toList();
  //       distributorsData = customerList;
  //       distibutor_name = distributorsData.first;
  //       // if (data != null) {
  //       //   //from edit page
  //       //   for (int i = 0; i < distributorsData.length; i++) {
  //       //     if (data?.distributorsData != null && data?.distributorsData == routeData[i]) {
  //       //       distributor_name = distributorsData[i];
  //       //       update();
  //       //     }
  //       //   }
  //       // }
  //       // if (data?.distributorsData == null) {
  //       //   distributor_name = Strings.distributorName;
  //       // }
  //       isLoading(false);
  //       update();
  //       viewSecondaryCustomers();
  //     }
  //     return customerList;
  //   } catch (error) {
  //     showErrorMessage(error);
  //     rethrow;
  //   }
  // }



  viewSecondaryCustomersAPICall() async {
    try {
      isLoading(true);
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";

      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSeondaryCustomer;
      print("ds name"+url);
      Dio dio = Dio();
      var body = {
        'filters':
        '{"customer":"$distibutor_name","owner":"$customerId","limit":"$itemCount","start":"$startCount"}'
      };
      // var body = {
      //   'filters': '{"customer_name": "","territory": ""}'
      // };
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
    customerList.clear();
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
