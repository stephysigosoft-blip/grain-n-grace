import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:grain_n_grace/Controllers/NewSalesOrderController.dart';
import 'package:grain_n_grace/Model/GstCategoryModel.dart';
import 'package:grain_n_grace/Model/brand_name_model.dart';
import 'package:grain_n_grace/Model/tax_category_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/PriceListModel.dart';
import '../Model/ViewThirdCustomerModel.dart';
import '../Model/secondary_customer_model.dart';
import '../Utils/Utils.dart';

class HelperContrller extends GetxController {
  Dio dio = Dio();

  @override
  void onInit() async {
    // await addCookiesonRequest();
    super.onInit();
  }

  // addCookiesonRequest() async {
  //   Directory appPath = await getApplicationDocumentsDirectory();
  //   var cookieJar = PersistCookieJar(
  //       ignoreExpires: true, storage: FileStorage(appPath.path + '/.cookies/'));
  //   dio.interceptors.add(CookieManager(cookieJar));
  // }

  Future<List<String>> getDistributors() async {
    List<String> distributorList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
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
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      print(url);
      Map<String, dynamic> queryParams = {
        "fields": jsonEncode(["customer_name", "name"]),
        "filters": '{}',
      };
      print(queryParams);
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
      List<dynamic> jsonData = response.data['message']['message'];
      if (response.statusCode == 200) {
        customerList.clear();
        jsonData.map((e) => customerList.add(e['customer_name'])).toList();
      }
      print("the fetched customer list is $customerList");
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
      print("The url for Secondary Customer$url");
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: {"fields": '["name"]', "limit_page_length": "500"});
      print(response);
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

      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["end_customer"]',
        "limit_page_length": "500"
      });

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

  Future<List<Customer>> customerIdAndName(String employee_Id) async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("Basic");
      String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getDistributors;
      print(url);
      dio.options.headers["Authorization"] = "$token";
      Map<String, dynamic> queryParams = {
        "fields": jsonEncode(["customer_name","name"]),
        "filters": employee_Id.isNotEmpty ? '{"sales_person":"$employee_Id"}' : '{}',
      };
      print(queryParams);
      final response = await dio.get(
        url,
        queryParameters: queryParams,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      print(url);
      print(response);
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['message']['message'];
        customerList.clear();
        jsonData.map((e) {
          customerList.add(Customer(
              customerId: e['name'] ?? '',
              customerName: e['customer_name'] ?? ''));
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

  Future<List<Customer>> secondaryCustomerIdAndName(String primary_Customer) async {
    List<Customer> customerList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getSecondaryCustomer;
      dio.options.headers["Authorization"] = "$token";
      Map<String, dynamic> queryParams = {
        "fields": '["name","end_customer"]',
      };
      if (primary_Customer.isNotEmpty) {
        queryParams["filters"] = '{"customer":"$primary_Customer"}';
      }
      var response = await dio.get(url, queryParameters:queryParams );
      print("Url for secondary Customer is  $url");
      print('Query Parameters: ${response.requestOptions.queryParameters}');
      print(response.data);
      List<dynamic> data = response.data['data'];
      print(response.data);
      List<SecondaryCustomerModel> customers = data
          .map((customer) => SecondaryCustomerModel.fromJson(customer))
          .toList();
      customerList = customers
          .map((customer) =>
          Customer(
              customerId: customer.name ?? '',
              customerName: customer.endCustomer?? ''))
          .toList();
      print(customerList.map((customer) => customer.customerName)
          .toList()
          .toString());
      return customerList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong, try again !!");
      rethrow;
    }
  }

  Future<List<ItemData>> itemNameAndCode() async {
    List<ItemData> items = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getItem;
      print(url);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["item_code","item_name","stock_uom"]',
        "filters": '{"disabled": ["=", "0"]}',
        "limit_page_length": "50000"
      });
      print(url);
      print('Query Parameters: ${response.requestOptions.queryParameters}');
      print(response.data);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        items.clear();
        jsonData
            .map((e) =>
            items.add(ItemData(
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

      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name","fare"]',
        "limit_page_length": "500"
      });
      List<dynamic> jsonData = response.data['data'];
      print('Query Parameters: ${response.requestOptions.queryParameters}');
      print(url);
      print(response.data);
      print(token);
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

  Future<PriceItem> priceList({required String customerId,
    required String itemCode,
    String customerName = ''}) async {
    PriceItem price = PriceItem(
        itemCode: itemCode, name: "", rate: "0.00", error: "");
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.priceList;
       debugPrint(token);
      print('customer name :$customerName');
      String priceList = await priceListName(customerName: customerName);
      print('pricelist name :$priceList');
      dio.options.headers["Authorization"] = "$token";
      var body = {
        "filters":
        '{"customer": "${customerId}","default_price_list": "$priceList"}'
      };
      print('pricelist api body:$body');
      var response = await dio.get(url, queryParameters: body);
      void printLongData(String data) {
        const int chunkSize = 1000; // You can adjust the chunk size based on your need.
        for (var i = 0; i < data.length; i += chunkSize) {
          print(data.substring(i, i + chunkSize > data.length ? data.length : i + chunkSize));
        }
      }
      printLongData("url${response.data}");
      print("lll${url}");
      if (response.statusCode == 200) {
        PriceListModel result = PriceListModel.fromJson(response.data);
        // result.message.forEach((element) {
        //   if (element.itemCode == itemCode) {
        //     priceList = element;
        //   }
        // });
        String? rate = result.message
            .firstWhere((element) => element.itemCode == itemCode, orElse: () =>  PriceItem(itemCode: itemCode, name: "", rate: "", error: ""))
            .name
            .toString() ?? "";
        debugPrint(rate==null ?"No matching rate found": "The fetched rate is $rate");
        price = result.message
            .firstWhereOrNull((element) => element.itemCode == itemCode) ??
            PriceItem(itemCode: itemCode, name: "", rate: "", error: "");
      }
      print("the rate is ${price.rate}");
      return price;
    } on DioException catch (error) {
      print("erroPricelist: ${error.response!.data}");
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
  }

  Future<String> priceListName({required String customerName}) async {
    String priceList = '';
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.defaultPriceList;

      dio.options.headers["Authorization"] = "$token";
      var body = {"filters": '{"customer_name": "${customerName}"}'};
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        if (response.data['message'].isNotEmpty) {
          priceList = response.data['message'][0]['default_price_list'] ?? "";
        }
      }
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      rethrow;
    }
    return priceList;
  }

  Future<List<String>> getChefName() async {
    List<String> chefList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getchefName;

      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["chef_name"]',
        "limit_page_length": "5000"
      });
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['data'];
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

  Future<List<BatchData>> getBatchNoList(String itemCode) async {
    List<BatchData> batchNoList = [];
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.batchNoList;

      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "filters": '{"item": "$itemCode","limit":"30","start":"0"}',
      });
      if (response.statusCode == 200) {
        print('batchnolist:${response.data['message']}');
        List<dynamic> jsonData = response.data['message'];
        batchNoList.clear();
        jsonData
            .map((e) =>
            batchNoList.add(BatchData(
                batchNo: e['batch_no'],
                manufacturingDate: DateTime.parse(e['manufacturing_date']))))
            .toList();
      }
      return batchNoList;
    } on DioException catch (error) {
      showToast(error.response!.data['exception'].runtimeType == String
          ? error.response!.data['exception']
          : "Oops Something went wrong try again !!");
      return batchNoList;
    }
  }

  Future<List<Customer>> fetchThirdCustomers(String Secondary_Id) async {
    List<Customer> customers = [];
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    String apiUrl = ApiConfigs.BASE_URL + ApiEndPoints.viewThirdCustomer;
    print("The Url is $apiUrl");
    var filtersJson = {
      "secondary_customer": Secondary_Id.isNotEmpty ? Secondary_Id : "",
    };
    try {
      print(filtersJson);
      final response = await dio.get(
        apiUrl,
        queryParameters: filtersJson,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      if (response.statusCode==200) {
        var jsonData = response.data["message"];
        List<dynamic> customerData = jsonData['message'];
        print("The response is ${response.data}");
        var customerList = customerData
            .map((customer) => ViewThirdCustomerModel.fromJson(customer))
            .toList();
        print(response.data);
        customers = customerList
            .map((thirdCustomer) => Customer(
          customerId: thirdCustomer.name.toString(),
          customerName: thirdCustomer.customer ?? "",
        ))
            .toList();
        if (customers.isNotEmpty) {
          print("Third customers: ${customers.map((c) => c.customerName).toList()}");
        } else if(customers.isEmpty) {
          print("No third customers available.");
        }
      } else if(response.data["message"]["success"]=="false") {
        showToast(response.data["message"]["message"]);
      }
    } catch (e) {
      print("Failed to fetch data: $e");
    }

    // Avoid accessing the first element without checking if the list is empty
    if (customers.isNotEmpty) {
      print(customers.first.customerName);
    }

    return customers; // Return the list of Customer objects
  }




  Future<List<Employee>> fetchEmployee() async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.fetchEmployee;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    try {
      var response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      print(response);
      if (response.statusCode == 200) {
        print('Success: ${response.data}');
        Map<String, dynamic> jsonData = response.data['message'];
        SalesResponse salesResponse = SalesResponse.fromJson(jsonData);
        List<Employee> employeeDetails = salesResponse.messages.map((message) {
          return Employee(
            customerName: message.salesPerson,
            customerId: message.userId,
            employee:message.employee
          );
        }).toList();

        print("The List $employeeDetails");
        return employeeDetails;
      } else {
        print('Error: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      showErrorToast(e.toString());
      print('Failed to fetch data: $e');
      return [];
    }
  }


  Future<List<String>> fetchTaxCategory() async {
    Dio dio = Dio();
    var token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.fetchTaxCategory;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    try {
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      if (response.statusCode == 200) {
        debugPrint("fetching tax category");
        final data = response.data['data'] as List<dynamic>?;
        final taxCategories = TaxCategoryModel.fromJsonList(data);
        final List<String> taxCategoryNames = taxCategories
            ?.map((category) => category.name)
            .whereType<String>()
            .toList() ??
            [];
        print(taxCategoryNames);
        return taxCategoryNames;
      }
    } on DioException catch (error) {
      final errorMessage = error.response?.data['exception'] ??
          "Oops! Something went wrong. Please try again.";
      showToast(errorMessage);
      return [];
    }
    return [];
  }








  Future<List<String>> fetchBrandName() async {
    String token = await getSavedObject("Basic");
    debugPrint(token);
    String url = ApiConfigs.BASE_URL + ApiEndPoints.fetchBrands;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    try {
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
   print(response.data);
      if (response.statusCode == 200) {
        final products = BrandModel.fromJson(response.data);
        final List<String> productNames = [];
        if (products.message != null && products.message!.message != null) {
          for (var messageItem in products.message!.message!) {
            productNames.add(messageItem.toString());
          }
        }
        debugPrint("The data fetched From brAnd Api ${productNames}");
        return productNames;
      }
    } on DioException catch (error) {
      showErrorToast(error.response?.data['exception'] ??
          "Oops! Something went wrong. Please try again.");
      return [];
    }
    return [];
  }

  Future<List<String>?> fetchSalesOrderId() async {
    String token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.salesOrderId;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Dio dio = Dio();
    try {
      dio.options.headers['Authorization'] =
          basicAuth;
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        SalesOrderResponse salesOrderResponse =
        SalesOrderResponse.fromJson(response.data);
        if (salesOrderResponse.success) {
          print(salesOrderResponse.salesOrders);
          return salesOrderResponse.salesOrders;
        }
      }
      return null;
    } catch (e) {
      showErrorToast(e.toString());
      print('Error: $e');
      return null;
    }
  }

  Future<BrandToItemModel?> getItemBasedOnBrand(String brand,
      double packageSize) async {
    String token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.itemAccordingToBrand;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    Dio dio = Dio();
    Map<String, dynamic> requestBody = {
      "brand": "$brand",
      "package_size": packageSize,
    };
    try {
      dio.options.headers['Authorization'] = basicAuth;
      final response = await dio.get(url, data: requestBody);
      debugPrint("the Response from itemAccording to barnd ${response.data.toString()}");
      if (response.statusCode == 200) {
        print(response.data);
        BrandToItemModel brandToItemModel = BrandToItemModel.fromJson(
            response.data);
        if (brandToItemModel.message?.success == true) {
          print(brandToItemModel
              .message?.message);
          return brandToItemModel;
        } else if (brandToItemModel.message?.success == false) {
          showToast(brandToItemModel.message?.message.toString() ?? "");
        }
      }
      return null;
    } catch (e) {
      showErrorToast(e.toString());
      print('Error: $e');
      return null;
    }
  }

  Future<List<String>?> getPackageSize() async {
    final Dio dio = Dio();
    String token = await getSavedObject("Basic");
    String url = ApiConfigs.BASE_URL + ApiEndPoints.getPackageSize;
    String basicAuth = 'Basic ' + base64Encode(utf8.encode(token));
    try {
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': basicAuth,
          },
        ),
      );
      if (response.statusCode == 200) {
        print(response.toString());
        final data = response.data['message']['message'];
        if (data is List) {
          final List<String> stringList = data.map((e) => e.toString()).toList();
          print("The packing Size fetched Are ${stringList}");
          return stringList;
        } else {
          print('Error: inner message field is not a list');
          return null;
        }
      } else {
        print('Error: ${response.statusCode}');
        return null;
      }
    }on DioException catch (e) {
      showErrorToast(e.response?.data.toString());
      return null;
    }
  }

}


class Employee {
  String customerId;
  String customerName;
  String employee;

  Employee({required this.customerId, required this.customerName, required this.employee});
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

class BatchData {
  final String batchNo;
  final DateTime manufacturingDate;

  BatchData({
    required this.batchNo,
    required this.manufacturingDate,
  });
}

class SalesResponse {
  final bool success;
  final List<SalesMessage> messages;

  SalesResponse({required this.success, required this.messages});

  // Factory method to create a SalesResponse object from JSON
  factory SalesResponse.fromJson(Map<String, dynamic> json) {
    return SalesResponse(
      success: json['success'] ?? false,
      messages: (json['message'] as List)
          .map((item) => SalesMessage.fromJson(item))
          .toList(),
    );
  }

  // Method to convert SalesResponse object to JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': messages.map((message) => message.toJson()).toList(),
    };
  }

  // Method to get the list of maps with both sales_person and user_id
  List<Map<String, String>> getSalesPersonDetails() {
    return messages
        .map((message) => {
              'sales_person': message.salesPerson,
              'user_id': message.userId,
            })
        .toList();
  }

  @override
  String toString() {
    return 'SalesResponse{success: $success, messages: $messages}';
  }
}

class SalesMessage {
  final String salesPerson;
  final String userId;
  final String employee;

  SalesMessage({required this.salesPerson, required this.userId,required this.employee});

  // Factory method to create a SalesMessage object from JSON
  factory SalesMessage.fromJson(Map<String, dynamic> json) {
    return SalesMessage(
      salesPerson: json['sales_person'] ?? '',
      userId: json['user_id'] ?? '',
      employee: json['employee'] ?? '',
    );
  }

  // Method to convert SalesMessage object to JSON
  Map<String, dynamic> toJson() {
    return {
      'sales_person': salesPerson,
      'user_id': userId,
      'employee': employee,
    };
  }

  @override
  String toString() {
    return 'SalesMessage{salesPerson: $salesPerson, userId: $userId, employee: $employee}';
  }
}

class SalesOrderResponse {
  final bool success;
  final List<String>? salesOrders;

  SalesOrderResponse({required this.success, this.salesOrders});

  factory SalesOrderResponse.fromJson(Map<String, dynamic> json) {
    return SalesOrderResponse(
      success: json['message']['success'],
      salesOrders: List<String>.from(json['message']['sales_orders'] ?? []),
    );
  }
}


class BrandToItemModel {
  Message2? message;
  BrandToItemModel({this.message});

  factory BrandToItemModel.fromJson(Map<String, dynamic> json) {
    return BrandToItemModel(
      message: json['message'] != null ? Message2.fromJson(json['message']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (message != null) {
      data['message'] = message!.toJson();
    }
    return data;
  }
}

class Message2 {
  bool? success;
  String? message;

  Message2({this.success, this.message});

  factory Message2.fromJson(Map<String, dynamic> json) {
    return Message2(
      success: json['success'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['message'] = message;
    return data;
  }
}



