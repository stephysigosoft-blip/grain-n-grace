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
  String quantity;

  DailyConsolidationData({
    required this.customer,
    required this.customerName,
    required this.endCustomer,
    required this.itemName,
    required this.quantity,
  });

  factory DailyConsolidationData.fromJson(Map<String, dynamic> json) =>
      DailyConsolidationData(
        customer: json["customer"],
        customerName: json["customer_name"],
        endCustomer: json["end_customer"],
        itemName: json["item_name"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "customer": customer,
        "customer_name": customerName,
        "end_customer": endCustomer,
        "item_name": itemName,
        "quantity": quantity,
      };
}
