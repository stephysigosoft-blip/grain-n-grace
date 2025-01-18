// To parse this JSON data, do
//
//     final priceListModel = priceListModelFromJson(jsonString);

import 'dart:convert';

PriceListModel priceListModelFromJson(String str) =>
    PriceListModel.fromJson(json.decode(str));

String priceListModelToJson(PriceListModel data) => json.encode(data.toJson());

class PriceListModel {
  List<PriceItem> message;

  PriceListModel({
    required this.message,
  });

  factory PriceListModel.fromJson(Map<String, dynamic> json) => PriceListModel(
        message: List<PriceItem>.from(
            json["message"].map((x) => PriceItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class PriceItem {
  String itemCode;
  String name;
  String rate;
  bool? success;
  String? error;

  PriceItem({
    required this.itemCode,
    required this.name,
    required this.rate,
    required this.error,
  });

  factory PriceItem.fromJson(Map<String, dynamic> json) => PriceItem(
      itemCode: json["item_code"],
      name: json["name"],
      rate: json["price_list_rate"].toString(),
      error: json["error"] ?? "");

  Map<String, dynamic> toJson() => {
        "item_code": itemCode,
        "name": name,
        "price_list_rate": rate,
        "error": error
      };
}
