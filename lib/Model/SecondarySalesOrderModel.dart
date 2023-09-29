// To parse this JSON data, do
//
//     final secondarySalesOrderModel = secondarySalesOrderModelFromJson(jsonString);

import 'dart:convert';

SecondarySalesOrderModel secondarySalesOrderModelFromJson(String str) =>
    SecondarySalesOrderModel.fromJson(json.decode(str));

String secondarySalesOrderModelToJson(SecondarySalesOrderModel data) =>
    json.encode(data.toJson());

class SecondarySalesOrderModel {
  List<SecondarySalesOrder> message;

  SecondarySalesOrderModel({
    required this.message,
  });

  factory SecondarySalesOrderModel.fromJson(Map<String, dynamic> json) =>
      SecondarySalesOrderModel(
        message: List<SecondarySalesOrder>.from(
            json["message"].map((x) => SecondarySalesOrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class SecondarySalesOrder {
  String name;
  String customer;
  String customerName;
  String secondaryCustomer;
  DateTime transactionDate;
  String status;
  String itemCode;
  String itemName;
  String qty;
  String rate;
  String discountAmount;
  String basicAmount;
  String tax;
  String itemTaxTemplate;
  String finalAmount;

  SecondarySalesOrder({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.secondaryCustomer,
    required this.transactionDate,
    required this.status,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.discountAmount,
    required this.basicAmount,
    this.itemTaxTemplate = '',
    required this.tax,
    required this.finalAmount,
  });

  factory SecondarySalesOrder.fromJson(Map<String, dynamic> json) =>
      SecondarySalesOrder(
        name: json["name"] ?? "No result",
        customer: json["customer"] ?? "No result",
        customerName: json["customer_name"] ?? "No result",
        secondaryCustomer: json["secondary_customer"] ?? "No result",
        transactionDate: DateTime.parse(json["transaction_date"]),
        status: json["status"] ?? "No result",
        itemCode: json["item_code"] ?? "No result",
        itemName: json["item_name"] ?? "No result",
        qty: json["qty"].toString(),
        rate: json["rate"].toString(),
        itemTaxTemplate: json["item_tax_template"] ?? "No result",
        discountAmount: json["discount_amount"].toString(),
        basicAmount: json["basic_amount"].toString(),
        tax: json["tax"].toString(),
        finalAmount: json["final_amount"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "secondary_customer": secondaryCustomer,
        "transaction_date":
            "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
        "status": status,
        "item_code": itemCode,
        "item_name": itemName,
        "qty": qty,
        "rate": rate,
        "discount_amount": discountAmount,
        "basic_amount": basicAmount,
        "item_tax_template": itemTaxTemplate,
        "tax": tax,
        "final_amount": finalAmount,
      };
}
