import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/DistributorModel.dart';
import '../Model/TerritoryModel.dart';

import '../Model/ViewPrimaryCustomerModel.dart';
import '../Utils/Utils.dart';

class PrimaryCustomerListingController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> territoryData = <String>[].obs;
  List<String> distributorsData = <String>[].obs;
  List<Message> customerList = <Message>[].obs;

  String territory = '';
  String distibutor_name = '';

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
        getTerritoryData();
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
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
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      DropDownModel requests = DropDownModel.fromJson(response.data);

      if (response.statusCode == 200) {
        for (int i = 0; i < requests.data.length; i++) {
          territoryData.add(requests.data.elementAt(i).name);
        }
        territory = territoryData.first;
        update();
        viewPrimaryCustomers();
        isLoading(false);
      } else {
        isLoading(false);
      }
      // return requests;
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
    }
  }

  viewPrimaryCustomers() async {
    try {
      isLoading(true);
      customerList.clear();
      var token = await getSavedObject("token") ?? "";
      print(distibutor_name + " " + territory);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewPrimaryCustomer;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_name": "$distibutor_name","territory": "$territory"}'
      };
      // var body = {
      //   'filters': '{"customer_name": "","territory": ""}'
      // };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        ViewPrimaryCustomerModel requests =
            ViewPrimaryCustomerModel.fromJson(response.data);
        customerList = requests.message;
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
}
