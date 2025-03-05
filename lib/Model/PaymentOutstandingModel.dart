
// To parse this JSON data, do
//
//     final paymentOutstandingModel = paymentOutstandingModelFromJson(jsonString);

import 'dart:convert';

PaymentOutstandingModel paymentOutstandingModelFromJson(String str) => PaymentOutstandingModel.fromJson(json.decode(str));

String paymentOutstandingModelToJson(PaymentOutstandingModel data) => json.encode(data.toJson());

class PaymentOutstandingModel {
  List<Message> message;

  PaymentOutstandingModel({
    required this.message,
  });

  factory PaymentOutstandingModel.fromJson(Map<String, dynamic> json) => PaymentOutstandingModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  String ageingRange;
  String customer;
  dynamic outstandingAmount;
  dynamic totalOutstanding;

  Message({
    required this.ageingRange,
    required this.customer,
    required this.outstandingAmount,
    required this.totalOutstanding,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    ageingRange: json["Ageing Range"]??"",
    customer: json["customer"]??"",
    outstandingAmount: json["outstanding_amount"]==null?0.00:json["outstanding_amount"],
    totalOutstanding: json["total_outstanding"]==null?0.00:json["total_outstanding"],
  );

  Map<String, dynamic> toJson() => {
    "Ageing Range": ageingRange,
    "customer": customer,
    "outstanding_amount": outstandingAmount,
    "total_outstanding":totalOutstanding
  };

    @override
   toString() {
    // TODO: implement toString
    return "Outstanding Amount :  $outstandingAmount";
  }
}
