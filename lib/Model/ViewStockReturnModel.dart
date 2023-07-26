// To parse this JSON data, do
//
//     final viewStockReturnModel = viewStockReturnModelFromJson(jsonString);

import 'dart:convert';

ViewStockReturnModel viewStockReturnModelFromJson(String str) =>
    ViewStockReturnModel.fromJson(json.decode(str));

String viewStockReturnModelToJson(ViewStockReturnModel data) =>
    json.encode(data.toJson());

class ViewStockReturnModel {
  List<StockReturn> message;

  ViewStockReturnModel({
    required this.message,
  });

  factory ViewStockReturnModel.fromJson(Map<String, dynamic> json) =>
      ViewStockReturnModel(
        message: List<StockReturn>.from(
            json["message"].map((x) => StockReturn.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class StockReturn {
  String customer;
  String customerName;
  DateTime date;
  String isReturn;
  String itemCode;
  String itemName;
  String quantity;
  String batchNo;
  String qualityInspection;

  StockReturn({
    required this.customer,
    required this.customerName,
    required this.date,
    required this.isReturn,
    required this.itemCode,
    required this.itemName,
    required this.quantity,
    required this.batchNo,
    required this.qualityInspection,
  });

  factory StockReturn.fromJson(Map<String, dynamic> json) => StockReturn(
        customer: json["customer"],
        customerName: json["customer_name"],
        date: DateTime.parse(json["date"]),
        isReturn: json["is_return"].toString(),
        itemCode: json["item_code"],
        itemName: json["item_name"],
        quantity: json["quantity"].toString(),
        batchNo: json["batch_no"],
        qualityInspection: json["quality_inspection"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "customer": customer,
        "customer_name": customerName,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "is_return": isReturn,
        "item_code": itemCode,
        "item_name": itemName,
        "quantity": quantity,
        "batch_no": batchNo,
        "quality_inspection": qualityInspection,
      };
}
