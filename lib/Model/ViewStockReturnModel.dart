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
  String name;
  String customerId;
  String customerName;
  String salesPersonName;
  DateTime? date;
  String itemName;
  String itemCode;
  String itemQuantity;
  String sku;
  String batchNo;
  DateTime? manufacturingDate;
  String qualityIssue;

  StockReturn({
    required this.name,
    required this.customerId,
    required this.customerName,
    required this.salesPersonName,
    required this.date,
    required this.itemCode,
    required this.itemName,
    required this.itemQuantity,
    required this.sku,
    required this.batchNo,
    required this.manufacturingDate,
    required this.qualityIssue,
  });

  factory StockReturn.fromJson(Map<String, dynamic> json) => StockReturn(
        name: json['name'] ?? "",
        customerId: json["customer_id"] ?? "No result",
        customerName: json["customer_name"] ?? "No result",
        salesPersonName: json["sales_person_name"] ?? "No result",
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        itemName: json["item_name"] ?? "No result",
        itemCode: json["item_code"] ?? "No result",
        itemQuantity: json["item_quantity"] == null
            ? "No result"
            : json["item_quantity"].toString(),
        sku: json["sku"] ?? "No result",
        batchNo: json["batch_no"] ?? "No result",
        manufacturingDate: json["manufacturing_date"] == null
            ? null
            : DateTime.parse(json["manufacturing_date"]),
        qualityIssue:
            json["quality_issue"] == null || json["quality_issue"].isEmpty
                ? "No issue"
                : json["quality_issue"],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        "customer_id": customerId,
        "customer_name": customerName,
        "sales_person_name": salesPersonName,
        "date":
            "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "item_name": itemName,
        "item_code": itemCode,
        "item_quantity": itemQuantity,
        "sku": sku,
        "batch_no": batchNo,
        "manufacturing_date":
            "${manufacturingDate?.year.toString().padLeft(4, '0')}-${manufacturingDate?.month.toString().padLeft(2, '0')}-${manufacturingDate?.day.toString().padLeft(2, '0')}",
        "quality_issue": qualityIssue,
      };
}
