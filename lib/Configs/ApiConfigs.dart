class ApiConfigs {
  static String BASE_URL = "https://fimuat.grainngrace.co/api/";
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
  ///////////////////Primay customer///////////////////////////
  static String createPrimaryCustomer = "resource/Customer";

}
