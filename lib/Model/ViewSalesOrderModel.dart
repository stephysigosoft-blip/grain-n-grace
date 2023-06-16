// To parse this JSON data, do
//
//     final viewSalesOrder = viewSalesOrderFromJson(jsonString);

import 'dart:convert';

ViewSalesOrderModel viewSalesOrderFromJson(String str) =>
    ViewSalesOrderModel.fromJson(json.decode(str));

String viewSalesOrderToJson(ViewSalesOrderModel data) =>
    json.encode(data.toJson());

class ViewSalesOrderModel {
  List<SalesData> message;

  ViewSalesOrderModel({
    required this.message,
  });

  factory ViewSalesOrderModel.fromJson(Map<String, dynamic> json) =>
      ViewSalesOrderModel(
        message: List<SalesData>.from(
            json["message"].map((x) => SalesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class SalesData {
  String name;
  String customer;
  String customerName;
  String status;
  String itemCode;
  String itemName;
  String qty;
  String rate;
  String amount;
  String finalAmount;
  String tax;
  String discount;
  SalesData(
      {required this.name,
      required this.customer,
      required this.customerName,
      required this.status,
      required this.itemCode,
      required this.itemName,
      required this.qty,
      required this.rate,
      required this.amount,
      required this.finalAmount,
      required this.tax,
      required this.discount});

  factory SalesData.fromJson(Map<String, dynamic> json) => SalesData(
        name: json["name"].toString(),
        customer: json["customer"].toString(),
        customerName: json["customer_name"].toString(),
        status: json["status"].toString(),
        itemCode: json["item_code"].toString(),
        itemName: json["item_name"].toString(),
        qty: json["qty"].toString(),
        rate: json["rate"].toString(),
        amount: json["basic_amount"].toString(),
        finalAmount: json["final_amount"].toString(),
        tax: json["tax"].toString(),
        discount: json["discount_amount"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "status": status,
        "item_code": itemCode,
        "item_name": itemName,
        "qty": qty,
        "rate": rate,
        "basic_amount": amount,
        "final_amount": finalAmount,
        "tax": tax,
        "discount_amount": discount,
      };
}
