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
  String name;

  ProductDemo({
    required this.name,
  });

  factory ProductDemo.fromJson(Map<String, dynamic> json) => ProductDemo(
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
      };
}
