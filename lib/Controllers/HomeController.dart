import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/NotificationController.dart';
import 'package:grain_n_grace/Model/CollectionChartModel.dart';
import 'package:intl/intl.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/LIneChartModel.dart';
import '../Model/PieChartModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';

class HomeController extends GetxController {
  RxString userName = "".obs;
  CollectionchartModel? collectionchart;
  PiechartModel? piechartmodel;
  LineChartModel? lineChartModel;
  RxBool isLoading = false.obs;
  RxBool loading = false.obs;
  RxBool dataloading = false.obs;
  RxBool mainloading = false.obs;
  Dio dio = Dio();
  List<String> customerName = [];
  List<String> secondaryCustomerName = [];
  RxList<Message> salesChartList = <Message>[].obs;
  RxList<Collection> collectionChartList = <Collection>[].obs;
  Map<String, double> outletChartList = {};
  String month = '';
  String distributors = '';
  String secondaryCustomerValue = '';
  String info = '';
  NotificationController notificationController = NotificationController();

  @override
  void onInit() async {
    // await addCookiesonRequest();
    getSavedObject('fullName').then((value) => userName.value = value);
    assignName();
    assignSecondaryName();
    update();
    notificationController.initialize();
    super.onInit();
  }

  // addCookiesonRequest() async {
  //   Directory appPath = await getApplicationDocumentsDirectory();
  //   var cookieJar = PersistCookieJar(
  //       ignoreExpires: true, storage: FileStorage(appPath.path + '/.cookies/'));
  //   dio.interceptors.add(CookieManager(cookieJar));
  // }

  assignName() async {
    mainloading(true);
    await Get.put(HelperContrller()).getCustomerName().then((value) {
      customerName.addAll(value);
      // customerName.insert(0, "All Distributors");
    });
    print("Customer Name: " + customerName.toString());
    if (customerName.length > 0) {
      distributors = customerName[0];
    }
    mainloading(false);
    String currentYear = DateFormat.y().format(DateTime.now());
    month = currentYear;
    if (customerName.length > 0) {
      lineChart(customerName[0], currentYear);
      collectionChart(customerName[0], "cash", currentYear);
    }
    update();
  }


  assignSecondaryName() async {
    await Get.put(HelperContrller()).getSecondaryCustomer().then((value) {
      secondaryCustomerName.addAll(value);
    });
    secondaryCustomerValue = secondaryCustomerName.elementAtOrNull(0) ?? "";
    String currentYear = DateFormat.y().format(DateTime.now());
    pieChart(secondaryCustomerName[0], currentYear);
  }

  collectionChart(
      String distributors, String modeofpayment, String year) async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.collectionchart;
      var body = {
        'filters':
            '{"customer_name": "$distributors","mode_of_payment":"$modeofpayment","year":"$year"}'
      };
      print("collection chart Body : " + body.toString());
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        print(response.data);
        CollectionchartModel data =
            CollectionchartModel.fromJson(response.data);
        print(response.data);
        collectionChartList.clear();
        data.message.forEach((element) {
          collectionChartList.add(element);
        });
        collectionChartList.refresh();
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }

  pieChart(String distributoroutlet, String year) async {
    try {
      loading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.piechart;
      var body = {
        'filters': '{"secondary_customer":"$distributoroutlet","year":"$year"}'
      };
      print("filter : " + body.toString());
      // var bodys = {'fields': '{"["*"]"}'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print("Resposne Code Pie Chart: " + response!.statusCode.toString());
      if (response.statusCode == 200) {
        print("Resposne of Pie Chart: " + response.data["message"]);
        if (response.data["message"] == "No Record Found") {
          outletChartList.clear();
        } else {
          PiechartModel data = PiechartModel.fromJson(response.data);
          print(response.data);
          // if (data.message[0].total!=null) {
          outletChartList.clear();
          data.message.forEach((element) {
            outletChartList.addAll({
              if (element.month != null && element.grandTotal != null)
                element.month!: element.grandTotal!
            });
          });
        }
        // }
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      outletChartList.clear();
      loading(false);
      update();
      throw Exception(error);
    } finally {
      loading(false);
    }
    return null;
  }

  lineChart(String distributorsales, String year) async {
    print("Base URL : " + ApiConfigs.BASE_URL + ApiEndPoints.linechart);
    try {
      dataloading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.linechart;
      var body = {
        'filters': '{"customer_name":"$distributorsales","year":"$year"}'
      };
      print("Body : " + body.toString());
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        LineChartModel data = LineChartModel.fromJson(response.data);
        print("Resposne ..." + response.data.toString());
        salesChartList.clear();
        data.message.map((element) {
          String month_short = "";
          if (element.month == "January") {
            month_short = "Jan";
          } else if (element.month == "February") {
            month_short = "Feb";
          } else if (element.month == "March") {
            month_short = "Mar";
          } else if (element.month == "April") {
            month_short = "Apr";
          } else if (element.month == "May") {
            month_short = "May";
          } else if (element.month == "June") {
            month_short = "Jun";
          } else if (element.month == "July") {
            month_short = "Jul";
          } else if (element.month == "August") {
            month_short = "Aug";
          } else if (element.month == "September") {
            month_short = "Sep";
          } else if (element.month == "October") {
            month_short = "Oct";
          } else if (element.month == "November") {
            month_short = "Nov";
          } else if (element.month == "December") {
            month_short = "Dec";
          }
          Message message = Message(
              customer: element.customer,
              customerName: element.customerName,
              grandTotal: element.grandTotal,
              month: month_short);
          salesChartList.add(message);
        }).toList();
        update();
        print("Sales Chart List Size : " + data.message.length.toString());
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      salesChartList.clear();
      update();
      throw Exception(error);
    } finally {
      dataloading(false);
    }
    return null;
  }
}
