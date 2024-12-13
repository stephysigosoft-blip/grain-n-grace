import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Model/ThirdSalesOrderModel.dart';
import '../Configs/ApiConfigs.dart';
import '../Model/ViewSecondaryCustomerModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class ViewThirdSalesOrderController extends GetxController {

  List<Customer> customerIdAndName = [];
  List<String> itemNameList = [];
  List<String> employeeList = [];
  String distibutor_name = '';
  String distibutor_code = '';
  Customer? customers;
  List<String> customerNameList = [];
  List<String> thirdCustomerNameList = [];
  List<String> itemList = [];
  int itemCount = 10;
  int startCount = 0;
  List<Message1> customerList = <Message1>[].obs;
  List<Customer> secondaryCustomerIdAndName = [];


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
        distibutor_name = customerIdAndName.first.customerName;
        distibutor_code = customerIdAndName.first.customerId;
        customers = customerIdAndName.first;
        update();
      }
      return customerList;
    } catch (error) {
      showErrorMessage(error);
      rethrow;
    }
  }



  List<dynamic> thirdsalescontrollerlist = <ThirdSalesOrderModel>[];
  var isLoading = false.obs;
  Future<void> fetchThirdSalesData() async {
    var token = await getSavedObject("token");
    Dio dio = Dio();
    try {
      isLoading.value = true;
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewThirdSalesOrder+'?fields=["*"]';
      print(url);
      dio.options.headers["Authorization"] = "$token";
      var body={"filters" :[["is_third_so","=",1]]};
      var response = await dio.get(url);
      print("The Response Obtained From Backend Is  $response");
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = response.data;
        List<dynamic> dataList = responseData['data'];
        if (dataList.isNotEmpty) {
          thirdsalescontrollerlist.clear();
          thirdsalescontrollerlist.addAll(
            dataList.map((json) => ThirdSalesOrderModel.fromJson(json)).toList(),
          );
          print(thirdsalescontrollerlist.first.name);
        }
      } else {
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }







}