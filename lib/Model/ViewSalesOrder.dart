// To parse this JSON data, do
//
//     final viewSalesOrder = viewSalesOrderFromJson(jsonString);

import 'dart:convert';

ViewSalesOrder viewSalesOrderFromJson(String str) =>
    ViewSalesOrder.fromJson(json.decode(str));

String viewSalesOrderToJson(ViewSalesOrder data) => json.encode(data.toJson());

class ViewSalesOrder {
  List<Message> message;

  ViewSalesOrder({
    required this.message,
  });

  factory ViewSalesOrder.fromJson(Map<String, dynamic> json) => ViewSalesOrder(
        message:
            List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class Message {
  String name;
  String customer;
  String customerName;
  Status status;
  String itemCode;
  String itemName;
  double qty;
  double rate;
  double amount;

  Message({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.status,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.amount,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        name: json["name"],
        customer: json["customer"],
        customerName: json["customer_name"],
        status: statusValues.map[json["status"]]!,
        itemCode: json["item_code"],
        itemName: json["item_name"],
        qty: json["qty"]?.toDouble(),
        rate: json["rate"]?.toDouble(),
        amount: json["amount"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "status": statusValues.reverse[status],
        "item_code": itemCode,
        "item_name": itemName,
        "qty": qty,
        "rate": rate,
        "amount": amount,
      };
}

enum Status { COMPLETED }

final statusValues = EnumValues({"Completed": Status.COMPLETED});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
