import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/DistributorModel.dart';
import 'package:grain_n_grace/Model/ProductdemolistingModel.dart';
import 'package:grain_n_grace/Model/ViewProductDemoFeedbackModel.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ViewProductDemoModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ChefController extends GetxController {
  RxBool isLoading = false.obs;
  String distributorName = "";
  String Chefname = "";
  String customer = "";
  String itemName = "";
  String itemCode = "";
  String fromDate = "";
  String productdemo = "";
  String toDate = "";
  int itemCount = 10;
  int startCount = 0;
  String secondaryCustomer = "";
  String radioButtonItem = 'Approved';
  String dates = "";
  List<String> distributorsData = [];

  List<Customer> customerList = [];
  List<Customer> secondaryCustomerList = [];
  List<ItemData> itemList = [];
  List<Message> viewproductdemofeedbacklist = [];
  List<Map<String, dynamic>> demoitems = [];
  List<String> chefs = <String>[].obs;
  List<String> distributorList = <String>[].obs;
  List<Map<String, dynamic>> itemfeedback = [];
  List<String> productdemoitem = <String>[].obs;

  File? selectedImage;

  TextEditingController feedbackfromdate = TextEditingController();
  TextEditingController feedbacktodate = TextEditingController();
  TextEditingController date = TextEditingController();
  TextEditingController feedback = TextEditingController();

  Future<String> selectMonths(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 1000)),
    );
    if (date != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(date);
      return formattedDate;
    } else {
      return "";
    }
  }

  var loadMore = false.obs;
  List<ProductDemo> productDemoList = [];

  Future<DateTime?> selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    return d;
  }

  viewProudctDemo() async {
    try {
      isLoading(true);
      List<ProductDemo> data = await viewProudctDemoAPICall();
      if (data.isNotEmpty) {
        productDemoList.addAll(data);
        update();
      }
      print('array length:${productDemoList.length}');
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view product demo:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  viewProudctDemoAPICall() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewProductDemo;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"customer_type":"Primary Customer","primary_customer": "$distributorName", "item":"$itemName", "from_date":"$fromDate","to_date":"$toDate", "limit":"$itemCount","start":"$startCount"}'
        // '{"customer_type":"Primary Customer","from_date":"2023-04-16","to_date":"2023-09-16","primary_customer":"GNGE0002","item":"FG0172-20"}'
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200 && response.data.isNotEmpty) {
        print(jsonEncode(response.data));
        ViewProductDemoModel result =
            ViewProductDemoModel.fromJson(response.data);
        return result.message;
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view product demo:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    }
    return <ProductDemo>[];
  }

  Future getImage(ImageSource imageSource) async {
    var img = await ImagePicker().pickImage(source: imageSource);
    selectedImage = File(img!.path);
    update();
  }

  void showDialouge(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            title: Text('Please choose media to select',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Poppins-Regular',
                    fontWeight: FontWeight.bold)),
            content: Container(
              height: MediaQuery.of(context).size.height / 6,
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      getImage(ImageSource.gallery);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.image),
                        Text('  From Gallery',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontFamily: 'Poppins-Regular',
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      getImage(ImageSource.camera);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.camera),
                        Text('  From Camera',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontFamily: 'Poppins-Regular',
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  addItems() {
    Map<String, dynamic> data = {
      "image": "$selectedImage",
      "item_name": "$itemName",
      "item": "$itemCode",
    };
    demoitems.add(data);
    selectedImage = null;
    itemName = "";
    itemCode = "";
    update();
  }

  Addnewproductdemo() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.addProductDemo;
      Dio dio = Dio();
      var body = jsonEncode({
        "chef_name": "${Chefname}",
        "primary_customer": "${distributorName}",
        "demonstrated_date": "${date.text}",
        "end_customer": '${secondaryCustomer}',
        "items": demoitems,
      });
      print(body);
      print(Chefname);
      print(distributorName);
      print(date.text);
      print(secondaryCustomer);
      print(demoitems);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        showToast("Product Added Successfully");
        Get.back();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      print(error.toString());
      throw Exception(error);
    } finally {}
    return null;
  }

  Viewdemofeedback() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.Viewdemofeedback;
      Dio dio = Dio();
      print(url);
      var body = {
        'filters':
            '{"customer_type":"Primary Customer","from_date":"${feedbackfromdate.text}","to_date":"${feedbacktodate.text}","primary_customer":"${distributorName}","limit":"${itemCount}","start":"${startCount}"}'

        //  '{"customer_type":"Primary Customer","from_date":"${feedbackfromdate.text}","to_date":"${feedbacktodate.text}","primary_customer":"${customer}","limit":"10","start":"0"}'
      };
      dio.options.headers["Authorization"] = "$token";
      print(body);
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(response.data);
      if (response.statusCode == 200) {
        ProductdemofeedbackModel res =
            ProductdemofeedbackModel.fromJson(response.data);
        viewproductdemofeedbacklist = res.message;
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response!.data);

        showToast(error.response?.data['exception']);
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  addItem() {
    Map<String, dynamic> data = {
      "item": "$itemCode",
      "item_name": "$itemName",
      "status": "$radioButtonItem",
      "feedback": "${feedback.text}",
    };
    itemfeedback.add(data);
    itemName = "";
    itemCode = "";
    feedback.clear();
    update();
  }

  adddemofeedback() async {
    try {
      var token = await getSavedObject("token") ?? "";
      var url = ApiConfigs.BASE_URL + ApiEndPoints.productdemofeedback;
      Dio dio = Dio();
      var body = jsonEncode({
        "product_demo": productdemo,
        "chef_name": Chefname,
        "demonstrated_date": date.text,
        "primary_customer": "${distributorName}",
        "end_customer": '${secondaryCustomer}',
        "item_feedback": {
          "item_feedback": itemfeedback,
        },
      });
      print("bodyy${body}");
      print(Chefname);
      print(date.text);
      print(productdemo);
      print(itemfeedback);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.post(url, data: body);
      print(response.data);
      if (response.statusCode == 200) {
        showToast("Product Demo Added Successfully");
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response?.data);
        if (e.response?.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response?.data['exception'] ?? "Error occured");
        }
      }
      print(error.toString());
      throw Exception(error);
    } finally {}
    return null;
  }

  Future<List<String>> fetchproductdemoitems() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.productdemoitem;
      print(url);
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: {
        "fields": '["name"]',
        'filters': '[["docstatus","=","1"]]',
        "limit_page_length": "10000"
      });
      print(url);
      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data['data'];
        print(response.data);
        productdemoitem.clear();
        jsonData.map((e) => productdemoitem.add(e['name'])).toList();
      }
      return productdemoitem;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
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
    }finally{
      isLoading(false);
      update();
    }
  }
}
