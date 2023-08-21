// To parse this JSON data, do
//
//     final viewStockReturnModel = viewProductDemoModelFromJson(jsonString);

import 'dart:convert';

ViewProductDemoModel viewProductDemoModelFromJson(String str) =>
    ViewProductDemoModel.fromJson(json.decode(str));

String viewProductDemoModelToJson(ViewProductDemoModel data) =>
    json.encode(data.toJson());

class ViewProductDemoModel {
  List<ProductDemo> message;

  ViewProductDemoModel({
    required this.message,
  });

  factory ViewProductDemoModel.fromJson(Map<String, dynamic> json) =>
      ViewProductDemoModel(
        message: List<ProductDemo>.from(
            json["message"].map((x) => ProductDemo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class ProductDemo {
  String demoName;
  String primaryCustomer;
  String customerName;
  String endCustomer;
  String nameOfEndCustomer;
  String chefName;
  DateTime demonstratedDate;
  String item;
  String itemName;
  String price;
  String image;

  ProductDemo({
    required this.demoName,
    required this.primaryCustomer,
    required this.customerName,
    required this.endCustomer,
    required this.nameOfEndCustomer,
    required this.chefName,
    required this.demonstratedDate,
    required this.item,
    required this.itemName,
    required this.price,
    required this.image,
  });

  factory ProductDemo.fromJson(Map<String, dynamic> json) => ProductDemo(
        demoName: json["demo_name"],
        primaryCustomer: json["primary_customer"],
        customerName: json["customer_name"],
        endCustomer: json["end_customer"],
        nameOfEndCustomer: json["name_of_end_customer"],
        chefName: json["chef_name"],
        demonstratedDate: DateTime.parse(json["demonstrated_date"]),
        item: json["item"],
        itemName: json["item_name"],
        price: json["price"].toString(),
        image: json["image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "demo_name": demoName,
        "primary_customer": primaryCustomer,
        "customer_name": customerName,
        "end_customer": endCustomer,
        "name_of_end_customer": nameOfEndCustomer,
        "chef_name": chefName,
        "demonstrated_date": demonstratedDate.toIso8601String(),
        "item": item,
        "item_name": itemName,
        "price": price,
        "image": image,
      };
}
