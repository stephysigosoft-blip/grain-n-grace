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
  String customer;
  String customerName;
  DateTime? date;
  int isReturn;
  String salesPerson;
  String itemCode;
  String itemName;
  String quantity;
  String batchNo;
  String description;
  String uom;
  DateTime? manufacturingDate;

  StockReturn({
    required this.name,
    required this.customer,
    required this.customerName,
    this.date,
    required this.isReturn,
    required this.salesPerson,
    required this.itemCode,
    required this.itemName,
    required this.quantity,
    required this.batchNo,
    required this.description,
    required this.uom,
    this.manufacturingDate,
  });

  factory StockReturn.fromJson(Map<String, dynamic> json) => StockReturn(
        name: json["name"] ?? "No result",
        customer: json["customer"] ?? "No result",
        customerName: json["customer_name"] ?? "No result",
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        isReturn: json["is_return"] ?? "No result",
        salesPerson: json["sales_person"] ?? "No result",
        itemCode: json["item_code"] ?? "No result",
        itemName: json["item_name"] ?? "No result",
        quantity: json["quantity"].toString(),
        batchNo: json["batch_no"] ?? "No result",
        description: json["description"] ?? "No result",
        uom: json["uom"] ?? "No result",
        manufacturingDate: json["manufacturing_date"] == null
            ? null
            : DateTime.parse(json["manufacturing_date"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "date":
            "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "is_return": isReturn,
        "sales_person": salesPerson,
        "item_code": itemCode,
        "item_name": itemName,
        "quantity": quantity,
        "batch_no": batchNo,
        "description": description,
        "uom": uom,
        "manufacturing_date":
            "${manufacturingDate?.year.toString().padLeft(4, '0')}-${manufacturingDate?.month.toString().padLeft(2, '0')}-${manufacturingDate?.day.toString().padLeft(2, '0')}",
      };
}
