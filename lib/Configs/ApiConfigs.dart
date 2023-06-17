import 'package:grain_n_grace/Utils/Utils.dart';

enum BaseUrl {
  grainAndGrace,
  matrixIndia,
}

abstract class BaseUrlConfig {
  late String baseUrl;
  saveBaseUrl();
  factory BaseUrlConfig(BaseUrl url) {
    switch (url) {
      case BaseUrl.grainAndGrace:
        return GrainAndGrace();
      case BaseUrl.matrixIndia:
        return MatrixIndia();
      default:
        return GrainAndGrace();
    }
  }
}
// class GrainAndGrace implements BaseUrlConfig {
//   @override
//   String get baseUrl => "https://fimuat.grainngrace.co/api/";

//   @override
//   set baseUrl(String baseUrl) {
//     baseUrl = "https://fimuat.grainngrace.co/api/";
//   }

//   @override
//   saveBaseUrl() async {
//     await savename('baseUrl', "https://fimuat.grainngrace.co/api/");
//   }
// }

class GrainAndGrace implements BaseUrlConfig {
  @override
  String get baseUrl => "https://fim.grainngrace.co/api/";

  @override
  set baseUrl(String baseUrl) {
    baseUrl = "https://fim.grainngrace.co/api/";
  }

  @override
  saveBaseUrl() async {
    await savename('baseUrl', "https://fim.grainngrace.co/api/");
  }
}

class MatrixIndia implements BaseUrlConfig {
  @override
  String get baseUrl => 'https://arouat.matrixindia.net.in/api/';

  @override
  set baseUrl(String baseUrl) {
    baseUrl = 'https://arouat.matrixindia.net.in/api/';
  }

  @override
  saveBaseUrl() async {
    await savename('baseUrl', 'https://arouat.matrixindia.net.in/api/');
  }
}

class ApiConfigs {
  static String BASE_URL = '';
  // static String API_URL = BASE_URL + "api/method/";
  static String IMAGE_URL = "";
}

class ApiEndPoints {
  static String login = "method/login";
  static String userStatus = "method/frappe.auth.get_logged_user";
  static String logout = "method/logout";
  static String home = "method/sales_invoice";
  static String createSalesOrder = "resource/Sales Order";
  static String viewSalesOrder = "method/primary_sales_order";
  static String viewDailySales = "method/daily_sales";
  static String createPrimaryCustomer = "resource/Customer";
  static String liveStock = "method/live_stock";
  static String getToken = "method/get_token";
  static String collectionchart = "method/collection_chart";
  static String getTerritory = "resource/Territory";
  static String getCustomerGroup = "resource/Customer Group";
  static String getRoute = "resource/Route";
  static String todayVisit = "method/today_visit";
  static String readrouteplan = "resource/Route Child";
  static String routeplan = "resource/Route Plan";
  static String editPrimaryCustomers = "resource/Customer";
  static String getDistributors = "resource/Customer";
  static String viewPrimaryCustomer = "method/primary_customer";
  static String createTodayVisit = "resource/Todays Visit";
  static String getRoutes = "resource/Route";
  static String getItem = "resource/Item";
  static String piechart = "method/secondary_sales_invoice";
  static String linechart = "method/sales_invoice";


}
