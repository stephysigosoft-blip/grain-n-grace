import 'package:grain_n_grace/Utils/Utils.dart';

enum BaseUrl {
  grainAndGrace,
  matrixIndia,
}

abstract class BaseUrlConfig {
  late String baseUrl;
  late String companyName;
  void saveBaseUrl();
  factory BaseUrlConfig(BaseUrl url) {
    switch (url) {
      case BaseUrl.grainAndGrace:
        return GrainAndGrace();
      case BaseUrl.matrixIndia:
        return MatrixIndia();
      // case BaseUrl.aromatrixIndia:
      // return AroMatrixIndia();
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
  //https://fim.grainngrace.co (live url)
  //https://fimuat.grainngrace.co(TEST URL)
  @override
  String get baseUrl => "https://fim.grainngrace.co/api/";

  @override
  saveBaseUrl() async {
    await savename('baseUrl', "https://fim.grainngrace.co/api/");
  }

  @override
  String get companyName => "Grain N Grace";

  @override
  set baseUrl(String baseUrl) {
    baseUrl = "https://fim.grainngrace.co/api/";
  }

  @override
  set companyName(String companyName) {
    companyName = "Grain N Grace";
  }
}

class MatrixIndia implements BaseUrlConfig {
//Test: https://arouat.matrixindia.net.in/api/
//live: https://aro.matrixindia.net.in/api/
  @override
  String get baseUrl => 'https://aro.matrixindia.net.in/api/';

  @override
  String get companyName => "Matrix India";

  @override
  saveBaseUrl() async {
    await savename('baseUrl', 'https://aro.matrixindia.net.in/api/');
  }

  @override
  set baseUrl(String _baseUrl) {
    baseUrl = 'https://aro.matrixindia.net.in/api/';
  }

  @override
  set companyName(String _companyName) {
    companyName = "Matrix India";
  }
}

// class AroMatrixIndia implements BaseUrlConfig {
//   @override
//   String get baseUrl => 'https://aro.matrixindia.net.in/api/';

//   @override
//   String get companyName => "Aromatrix ";

//   @override
//   saveBaseUrl() async {
//     await savename('baseUrl', 'https://aro.matrixindia.net.in/api/');
//   }

//   @override
//   set baseUrl(String _baseUrl) {
//     baseUrl = 'https://aro.matrixindia.net.in/api/';
//   }

//   @override
//   set companyName(String _companyName) {
//     companyName = "Aromatrix";
//   }
// }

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
  static String createPrimaryCustomer = "method/create_customer";
  static String liveStock = "method/live_stock";
  static String getToken = "method/get_token";
  static String collectionchart = "method/new_collection_chart";
  static String getTerritory = "resource/Territory";
  static String getCustomerGroup = "resource/Customer Group";
  static String getRoute = "resource/Route";
  static String todayVisit = "method/new_today_visit";
  static String routeplan = "method/route_plan";
  // static String editPrimaryCustomers = "resource/Customer";
  static String editPrimaryCustomers = "method/edit_customer";
  static String getDistributors = "resource/Customer";
  static String viewPrimaryCustomer = "method/primary_customer";
  static String createTodayVisit = "resource/Today Visit";
  static String getRoutes = "resource/Route";
  static String getItem = "resource/Item";
  static String piechart = "method/new_outlet_chart_secondary_sales_order";
  static String linechart = "method/new_sales_chart";
  static String getSecondaryCustomer = "resource/End Customer";
  static String createSecondaryCustomer = "resource/End Customer";
  static String editSecondaryCustomers = "resource/End Customer";
  static String viewSeondaryCustomer = "method/end_customer";
  static String attendance = "method/create_attendance_request";
  static String getattendance = "method/monthly_attendance";
  static String viewSecondarySalesOrder = "method/new_secondary_sales_order";
  static String viewStockReturn = "method/view_daily_stock_return";
  static String viewExpense = "method/expense_view";
  static String viewExpensereport = "method/expense_list";
  static String leavereport = "method/leave_report";
  static String leaveapplication = "resource/Leave Application";
  static String addleaveapplication = "resource/Leave Application";
  static String leavetype = "method/leave_type_list";
  static String viewDailyConsolidation = "method/view_daily_consolidation";
  static String editDailyConsolidation = "resource/Daily Consolidation";
  static String uploadFile = "method/upload_file";
  static String getClaimTypes = "resource/Expense Claim Type";
  static String getModes = "resource/Expense Mode";
  static String createExpenseReimbursement = "method/expense_claim_creation";
  static String stockReturns = "method/dsr_creation";
  static String viewBudget = "method/budget_actual_report";
  static String getNameAndDesignation = "method/employee_designation";
  static String priceList = "method/latest_item_price";
  static String viewProductDemo = "method/new_product_demo";
  static String viewchefPerfomace = "method/chef_performance1";
  static String getchefName = "resource/Chef List";
  static String getBrochures = "method/brochure_list";
  static String addCompetitor = "resource/New Competitor Analysis";
  static String getCompetitor = "resource/New Competitor Analysis";
  static String viewCompetitorAnalysis = "method/competitor_analysis_report";
  static String getCompetitorType = "resource/Competitor Type";
  static String addProductDemo = "resource/Product Demo";
  static String Viewdemofeedback = "method/product_demo_feedback";
  static String addSampleFeedback = "resource/Sample Feedback";
  static String paymentEntry = "resource/Payment Entry";
  static String productdemofeedback = "method/create_product_demo_feedback";
  static String productdemoitem = "resource/Product Demo";
  static String LeaveApprover = "method/view_employee_user_leave_approver";
  static String viewCustomerList = "resource/Customer";
  static String viewPaymentEntry = "method/payment_entry_list";
  static String primaryOrderList = "method/primary_order_list";
  static String secondaryOrderList = "method/secondary_order_list";
  static String taxTemplateEmptyState =
      "method/view_item_and_item_tax_template";
  static String taxTemplate = "method/item_tax_list";
  static String getGstCategory = "method/list_gst_category";
  static String customerPaymentDetails = "method/customer_payment_time_log";
  static String paymentOutstandingReport = "method/payment_outstanding_report";
  static String itemwiseforcast = "method/view_monthly_sales_forecast";
  static String defaultPriceList = "method/customer_default_price_list";
  static String leaveBalanceList = "method/leave_balance_report";
  static String batchNoList = "method/batch_no_list";
  static String getCompetitorList = "method/get_competitor_profile_list";
  static String getSalesPersonName = "method/sales_person_list";
}
