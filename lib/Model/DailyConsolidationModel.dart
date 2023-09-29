import 'dart:convert';

DailyConsolidationModel dailyConsolidationModelFromJson(String str) =>
    DailyConsolidationModel.fromJson(json.decode(str));

String dailyConsolidationModelToJson(DailyConsolidationModel data) =>
    json.encode(data.toJson());

class DailyConsolidationModel {
  List<DailyConsolidationData> message;

  DailyConsolidationModel({
    required this.message,
  });

  factory DailyConsolidationModel.fromJson(Map<String, dynamic> json) =>
      DailyConsolidationModel(
        message: List<DailyConsolidationData>.from(
            json["message"].map((x) => DailyConsolidationData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class DailyConsolidationData {
  String customer;
  String customerName;
  String endCustomer;
  String itemName;
  String name;
  String quantity;

  DailyConsolidationData({
    this.name = '',
    required this.customer,
    required this.customerName,
    required this.endCustomer,
    required this.itemName,
    required this.quantity,
  });

  factory DailyConsolidationData.fromJson(Map<String, dynamic> json) =>
      DailyConsolidationData(
        name: json['name'] ?? "No result",
        customer: json["customer"] ?? "No result",
        customerName: json["customer_name"] ?? "No result",
        endCustomer: json["end_customer"] ?? "No result",
        itemName: json["item_name"] ?? "No result",
        quantity: json["quantity"] ?? "No result",
      );

  Map<String, dynamic> toJson() => {
        "customer": customer,
        'name': name,
        "customer_name": customerName,
        "end_customer": endCustomer,
        "item_name": itemName,
        "quantity": quantity,
      };
}
