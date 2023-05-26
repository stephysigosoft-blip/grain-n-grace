// To parse this JSON data, do
//
//     final viewSalesOrder = viewSalesOrderFromJson(jsonString);

import 'dart:convert';

ViewSalesOrder viewSalesOrderFromJson(String str) =>
    ViewSalesOrder.fromJson(json.decode(str));

String viewSalesOrderToJson(ViewSalesOrder data) => json.encode(data.toJson());

class ViewSalesOrder {
  List<SalesData> message;

  ViewSalesOrder({
    required this.message,
  });

  factory ViewSalesOrder.fromJson(Map<String, dynamic> json) => ViewSalesOrder(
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
  double qty;
  double rate;
  double amount;

  SalesData({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.status,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.amount,
  });

  factory SalesData.fromJson(Map<String, dynamic> json) => SalesData(
        name: json["name"],
        customer: json["customer"],
        customerName: json["customer_name"],
        status: json["status"],
        itemCode: json["item_code"],
        itemName: json["item_name"],
        qty: json["qty"]?.toDouble(),
        rate: json["rate"]?.toDouble(),
        amount: json["amount"]?.toDouble(),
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
        "amount": amount,
      };
}
