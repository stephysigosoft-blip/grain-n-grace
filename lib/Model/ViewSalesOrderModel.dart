// To parse this JSON data, do
//
//     final viewSalesOrderModel = viewSalesOrderModelFromJson(jsonString);

import 'dart:convert';

ViewSalesOrderModel viewSalesOrderModelFromJson(String str) =>
    ViewSalesOrderModel.fromJson(json.decode(str));

String viewSalesOrderModelToJson(ViewSalesOrderModel data) =>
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
  DateTime transactionDate;
  String status;
  String itemCode;
  String itemName;
  String qty;
  String rate;
  String discountAmount;
  String basicAmount;
  String itemTaxTemplate;
  String tax;
  String finalAmount;
  String brand;
  String packagingSize;

  SalesData({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.transactionDate,
    required this.status,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.discountAmount,
    required this.basicAmount,
    required this.itemTaxTemplate,
    required this.tax,
    required this.finalAmount,
    required this.brand,
    required this.packagingSize
  });

  factory SalesData.fromJson(Map<String, dynamic> json) => SalesData(
        name: json["name"],
        customer: json["customer"],
        customerName: json["customer_name"],
        transactionDate: DateTime.parse(json["transaction_date"]),
        status: json["status"],
        itemCode: json["item_code"],
        itemName: json["item_name"],
        qty: json["qty"].toString(),
        rate: json["rate"].toString(),
        discountAmount: json["discount_amount"].toString(),
        basicAmount: json["basic_amount"].toString(),
        itemTaxTemplate: json["item_tax_template"].toString(),
        tax: json["tax"].toString(),
        finalAmount: json["final_amount"].toString(),
        brand: json["brand"] != null ? json["brand"].toString() : "",
       packagingSize:  json["sample_order_package_size"] != null ? json["sample_order_package_size"].toString() : "",
  );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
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
        "brand":brand,
        "sample_order_package_size":packagingSize
      };
}
