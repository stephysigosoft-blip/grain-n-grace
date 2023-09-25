import 'package:dio/dio.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/PriceListModel.dart';
import '../Utils/Utils.dart';

class HelperContrller extends GetxController {
  Future<List<String>> getDistributors() async {
    List<String> distributorList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        distributorList.clear();
        jsonData.map((e) => distributorList.add(e['name'])).toList();
      }
      return distributorList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getRoutes() async {
    List<String> routeList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getRoutes;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        routeList.clear();
        jsonData.map((e) => routeList.add(e['name'])).toList();
      }
      return routeList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getItemCode() async {
    List<String> itemCodeList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        'fields': '["item_code"]',
        "limit_page_length": "500"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        itemCodeList.clear();
        jsonData.map((e) => itemCodeList.add(e['item_code'])).toList();
      }
      return itemCodeList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getItemName() async {
    List<String> itemName = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["item_name"]',
        "limit_page_length": "500"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        itemName.clear();
        jsonData.map((e) => itemName.add(e['item_name'])).toList();
      }
      return itemName;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getCustomerName() async {
    List<String> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["customer_name"]',
        "limit_page_length": "5000000"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['customer_name'])).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getCustomerID() async {
    List<String> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name"]',
        "limit_page_length": "5000000"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['name'])).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getSecondaryCustomer() async {
    List<String> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSecondaryCustomer;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['name'])).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getSecondaryCustomerName() async {
    List<String> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSecondaryCustomer;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["end_customer"]',
        "limit_page_length": "500"
      });
      print(response.data);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['end_customer'])).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<Customer>> customerIdAndName() async {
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
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['data'];
        customerList.clear();
        jsonData.map((e) {
          if (e['name'] == 'GNGS0017') {
            print(e['customer_name']);
          }
          if (e['name'] == 'GNGE0004') {
            print(e['customer_name']);
          }
          customerList.add(Customer(
              customerId: e['name'], customerName: e['customer_name']));
        }).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<Customer>> secondaryCustomerIdAndName() async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSecondaryCustomer;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","end_customer"]',
        "limit_page_length": "10000"
      });
      print(url);
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['data'];
        customerList.clear();
        jsonData.map((e) {
          if (e['name'] == 'ECUST0010') {
            print(e['end_customer']);
          }
          customerList.add(
              Customer(customerId: e['name'], customerName: e['end_customer']));
        }).toList();
      }
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<ItemData>> itemNameAndCode() async {
    List<ItemData> items = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["item_code","item_name","stock_uom"]',
        "limit_page_length": "50000"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        items.clear();
        jsonData
            .map((e) => items.add(ItemData(
                itemCode: e['item_code'],
                itemName: e['item_name'],
                stockUom: e['stock_uom'])))
            .toList();
      }
      return items;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<Modes>> getModes() async {
    List<Modes> modesList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getModes;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","fare"]',
        "limit_page_length": "500"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        modesList.clear();
        jsonData
            .map((e) => modesList.add(Modes(name: e['name'], fare: e['fare'])))
            .toList();
      }
      return modesList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future getCompetitorName() async {
    List<String> nameList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getCompetitor;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["competitor_name"]',
        "limit_page_length": "10000"
      });
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        nameList.clear();
        jsonData.map((e) => nameList.add(e['competitor_name'])).toList();
      }
      return nameList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future getCompetitorType() async {
    List<String> nameList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getCompetitorType;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        nameList.clear();
        jsonData.map((e) => nameList.add(e['name'])).toList();
      }
      return nameList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<PriceItem> priceList(
      {required String customerId, required String itemCode}) async {
    PriceItem priceList = PriceItem(itemCode: itemCode, name: "", rate: "0.00");
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.priceList;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var body = {"filters": '{"customer": "${customerId}"}'};
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        PriceListModel result = PriceListModel.fromJson(response.data);
        result.message.forEach((element) {
          if (element.itemCode == itemCode) {
            priceList = element;
          }
        });
      }
      return priceList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<List<String>> getChefName() async {
    List<String> chefList = [];
    try {
      var token = await getSavedObject("token");
      print(token);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getchefName;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["chef_name"]',
        "limit_page_length": "5000"
      });
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['data'];
        print(response.data);
        chefList.clear();
        jsonData.map((e) => chefList.add(e['chef_name'])).toList();
      }
      return chefList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }
}

class Customer {
  String customerId;
  String customerName;

  Customer({required this.customerId, required this.customerName});
}

class ItemData {
  String itemName;
  String itemCode;
  final String stockUom;
  ItemData(
      {required this.itemName, required this.itemCode, this.stockUom = ""});
}

class Modes {
  final dynamic name;
  final dynamic fare;

  Modes({required this.name, required this.fare});
}
