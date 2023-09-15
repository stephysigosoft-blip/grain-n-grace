// To parse this JSON data, do
//
//     final paymentEntryModel = paymentEntryModelFromJson(jsonString);

import 'dart:convert';

PaymentEntryModel paymentEntryModelFromJson(String str) => PaymentEntryModel.fromJson(json.decode(str));

String paymentEntryModelToJson(PaymentEntryModel data) => json.encode(data.toJson());

class PaymentEntryModel {
  List<Message> message;

  PaymentEntryModel({
    required this.message,
  });

  factory PaymentEntryModel.fromJson(Map<String, dynamic> json) => PaymentEntryModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  String name;
  String party;
  String customerName;
  DateTime postingDate;
  dynamic receiversEmailAddress;
  String remarks;
  double paidAmount;
  String modeOfPayment;
  String? customerGroup;

  Message({
    required this.name,
    required this.party,
    required this.customerName,
    required this.postingDate,
    required this.receiversEmailAddress,
    required this.remarks,
    required this.paidAmount,
    required this.modeOfPayment,
    required this.customerGroup,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"],
    party: json["party"],
    customerName: json["customer_name"],
    postingDate: DateTime.parse(json["posting_date"]),
    receiversEmailAddress: json["receivers_email_address"],
    remarks: json["remarks"],
    paidAmount: json["paid_amount"]?.toDouble(),
    modeOfPayment: json["mode_of_payment"],
    customerGroup: json["customer_group"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "party": party,
    "customer_name": customerName,
    "posting_date": "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
    "receivers_email_address": receiversEmailAddress,
    "remarks": remarks,
    "paid_amount": paidAmount,
    "mode_of_payment": modeOfPayment,
    "customer_group": customerGroup,
  };
}
