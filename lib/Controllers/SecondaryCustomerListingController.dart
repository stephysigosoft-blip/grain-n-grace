import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';

class SecondaryCustomerListingController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> distributorsData = <String>[].obs;
  List<Message> customerList = <Message>[].obs;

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
    getDistributors();
  }

  Future<void> getDistributors() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
      print(url);
      Response response = await dio.get(url, queryParameters: {
        "fields": '["customer_name"]',
        "limit_page_length": "500"
      });
      DistributorModel requests = DistributorModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          distributorsData.add(requests.data.elementAt(i).customerName);
        }
        distibutor_name = distributorsData.first;
        viewSecondaryCustomersAPICall();
      } else {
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
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";
      print(distibutor_name);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewSeondaryCustomer;
      Dio dio = Dio();
      var body = {
        'filters':
        '{"customer": "$distibutor_name","limit":"$itemCount","start":"$startCount"}'
      };
      // var body = {
      //   'filters': '{"customer_name": "","territory": ""}'
      // };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        ViewSecondaryCustomerModel result =
        ViewSecondaryCustomerModel.fromJson(response.data);
        // customerList = result.message;
        return result.message;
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
    try {
      isLoading1(true);
      List<Message> data = await viewSecondaryCustomersAPICall();
      if (data.isNotEmpty) {
        List<Message> newSalesList = [];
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
