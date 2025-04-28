import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum BaseUrl {
  grainAndGrace,
  matrixIndia,
}

abstract class BaseUrlConfig {
  String get baseUrl;
  String get companyName;
  Future<void> saveBaseUrl();

  factory BaseUrlConfig(BaseUrl url) {
    switch (url) {
      case BaseUrl.grainAndGrace:
        return GrainAndGrace();
      case BaseUrl.matrixIndia:
        return MatrixIndia();
      default:
        throw ArgumentError('Unknown BaseUrl: $url');
    }
      }
}

class GrainAndGrace implements BaseUrlConfig {
  //https://gfiuat.frappe.cloud (live url)
  //https://fimuat.grainngrace.co(TEST URL)
  static const String url ="https://fim.grainngrace.co/";

  @override
  String get baseUrl => "$url/api/";

  @override
  String get companyName => "Grain N Grace";

  @override
  Future<void> saveBaseUrl() async {
    await savename('baseUrl', baseUrl);
  }
}

class MatrixIndia implements BaseUrlConfig {
//Test: https://arouat.matrixindia.net.in/api/
//live: https://aro.matrixindia.net.in/api/
  static const String url = 'https://aro.matrixindia.net.in';

  @override
  String get baseUrl => '$url/api/';

  @override
  String get companyName => "Matrix India";

  @override
  Future<void> saveBaseUrl() async {
    await savename('baseUrl', baseUrl);
  }
}

class ApiConfigs {
  static String BASE_URL = "";
  static void updateConfigs(BaseUrl selectedCompany) {
    var config = BaseUrlConfig(selectedCompany);
    BASE_URL = config.baseUrl;
  }

  static Future<void> persistSelectedCompany(BaseUrl selectedCompany) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedCompany', selectedCompany.toString());
    updateConfigs(selectedCompany);
  }

  static Future<void> loadPersistedCompany() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? companyString = prefs.getString('selectedCompany');

    if (companyString != null) {
      BaseUrl selectedCompany = BaseUrl.values.firstWhere(
          (e) => e.toString() == companyString,
          orElse: () => BaseUrl.grainAndGrace);
      updateConfigs(selectedCompany);
    }
  }

  static Future<void> clearPersistedCompany() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('selectedCompany');
    BASE_URL = "";
  }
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
  static String getDistributors = "method/grain_n_grace.grain_n_grace.api.generic.get_customers";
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
  static String viewThirdCustomer = "method/grain_n_grace.grain_n_grace.api.generic.get_third_customer";
  static String attendance = "method/create_attendance_request";
  static String getattendance = "method/monthly_attendance";
  static String viewSecondarySalesOrder = "method/new_secondary_sales_order";
  static String viewThirdSalesOrder = "method/grain_n_grace.grain_n_grace.api.order.view_third_sales_orders";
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
  static String createExpenseReimbursement = "method/grain_n_grace.grain_n_grace.api.expense.create_expense_claim";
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
  static String postEditExpenseReimbursement = "method/grain_n_grace.grain_n_grace.api.generic.edit_expense_claim";
  static String createThirdSalesOrder= "method/grain_n_grace.grain_n_grace.api.generic.create_third_sales_order";
  static String fetchproformaInvoice="method/grain_n_grace.grain_n_grace.api.document.generate_so_pd";
  static String fetchEmployee="method/grain_n_grace.grain_n_grace.api.generic.get_subordinate_sales_persons";
  static String fetchTaxCategory="resource/Tax Category";
  static String fetchBrands="method/grain_n_grace.grain_n_grace.api.generic.get_allowed_brands";
  static String expenseClaimEDit="method/grain_n_grace.grain_n_grace.api.expense.list_expense_claim";
  static String salesOrderId="method/grain_n_grace.grain_n_grace.api.document.get_sales_orders";
  static String itemAccordingToBrand="method/grain_n_grace.grain_n_grace.api.generic.get_item";
  static String createOfficeExpense= "method/grain_n_grace.grain_n_grace.api.expense.create_expense_claim";
  static String createThirdCustomer= "method/grain_n_grace.grain_n_grace.api.generic.create_third_customer";
  static String getPackageSize= "method/grain_n_grace.grain_n_grace.api.generic.get_package_sizes";
  static String editThirdCustomer= "method/grain_n_grace.grain_n_grace.api.generic.edit_customer";
  static String editThirdSalesOrder= "method/grain_n_grace.grain_n_grace.api.order.edit_sales_order";
  static String getSalarySlip="method/grain_n_grace.grain_n_grace.api.document.get_salary_slip";
  static String getSalesOrders="/method/grain_n_grace.grain_n_grace.api.document.get_sales_orders";
  static String performaInvoice="method/grain_n_grace.grain_n_grace.api.document.generate_so_pdf";
  static String getThirdSalesOrderForEditing="method/grain_n_grace.grain_n_grace.api.order.get_order_details";
  static String getCustomerAddress="method/grain_n_grace.grain_n_grace.api.address.fetch_customer_address";
}
