// To parse this JSON data, do
//
//     final primaryOrderListModel = primaryOrderListModelFromJson(jsonString);

import 'dart:convert';

PrimaryOrderListModel primaryOrderListModelFromJson(String str) =>
    PrimaryOrderListModel.fromJson(json.decode(str));

String primaryOrderListModelToJson(PrimaryOrderListModel data) =>
    json.encode(data.toJson());

class PrimaryOrderListModel {
  List<PrimaryOrderListData> message;

  PrimaryOrderListModel({
    required this.message,
  });

  factory PrimaryOrderListModel.fromJson(Map<String, dynamic> json) =>
      PrimaryOrderListModel(
        message: List<PrimaryOrderListData>.from(
            json["message"].map((x) => PrimaryOrderListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class PrimaryOrderListData {
  String name;
  String customer;
  String customerName;
  DateTime transactionDate;
  String year;
  String status;
  String finalAmount;
  String month;

  PrimaryOrderListData({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.transactionDate,
    required this.year,
    required this.status,
    required this.finalAmount,
    required this.month,
  });

  factory PrimaryOrderListData.fromJson(Map<String, dynamic> json) =>
      PrimaryOrderListData(
        name: json["name"],
        customer: json["customer"],
        customerName: json["customer_name"],
        transactionDate: DateTime.parse(json["transaction_date"]),
        year: json["year"].toString(),
        status: json["status"],
        finalAmount: json["final_amount"].toString(),
        month: json["month"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "transaction_date":
            "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
        "year": year,
        "status": status,
        "final_amount": finalAmount,
        "month": month,
      };
}
