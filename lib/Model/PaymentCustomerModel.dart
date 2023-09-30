// To parse this JSON data, do
//
//     final paymentCustomerModel = paymentCustomerModelFromJson(jsonString);

import 'dart:convert';

PaymentCustomerModel paymentCustomerModelFromJson(String str) => PaymentCustomerModel.fromJson(json.decode(str));

String paymentCustomerModelToJson(PaymentCustomerModel data) => json.encode(data.toJson());

class PaymentCustomerModel {
  List<Message> message;

  PaymentCustomerModel({
    required this.message,
  });

  factory PaymentCustomerModel.fromJson(Map<String, dynamic> json) => PaymentCustomerModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  DateTime postingDate;
  double paidAmount;
  String? customerGroup;
  dynamic image;
  dynamic screenshot;
  String? territory;

  Message({
    required this.postingDate,
    required this.paidAmount,
    required this.customerGroup,
    required this.image,
    required this.screenshot,
    required this.territory,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    postingDate: DateTime.parse(json["posting_date"]),
    paidAmount: json["paid_amount"]?.toDouble(),
    customerGroup: json["customer_group"],
    image: json["image"],
    screenshot: json["screenshot"],
    territory: json["territory"],
  );

  Map<String, dynamic> toJson() => {
    "posting_date": "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
    "paid_amount": paidAmount,
    "customer_group": customerGroup,
    "image": image,
    "screenshot": screenshot,
    "territory": territory,
  };
}
