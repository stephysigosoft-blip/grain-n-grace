// To parse this JSON data, do
//
//     final dailySalesModel = dailySalesModelFromJson(jsonString);

import 'dart:convert';

import 'package:grain_n_grace/Screens/DailySales/DailySales.dart';

DailySalesModel dailySalesModelFromJson(String str) =>
    DailySalesModel.fromJson(json.decode(str));

String dailySalesModelToJson(DailySalesModel data) =>
    json.encode(data.toJson());

class DailySalesModel {
  List<DailySalesData> message;

  DailySalesModel({
    required this.message,
  });

  factory DailySalesModel.fromJson(Map<String, dynamic> json) =>
      DailySalesModel(
        message: List<DailySalesData>.from(
            json["message"].map((x) => DailySalesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class DailySalesData {
  String name;
  String customer;
  DateTime postingDate;
  String itemCode;
  String itemName;
  int qty;

  DailySalesData({
    required this.name,
    required this.customer,
    required this.postingDate,
    required this.itemCode,
    required this.itemName,
    required this.qty,
  });

  factory DailySalesData.fromJson(Map<String, dynamic> json) => DailySalesData(
        name: json["name"],
        customer: json["customer"],
        postingDate: DateTime.parse(json["posting_date"]),
        itemCode: json["item_code"],
        itemName: json["item_name"],
        qty: json["qty"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "posting_date":
            "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
        "item_code": itemCode,
        "item_name": itemName,
        "qty": qty,
      };
}
