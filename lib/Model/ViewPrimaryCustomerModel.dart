// To parse this JSON data, do
//
//     final viewPrimaryCustomerModel = viewPrimaryCustomerModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ViewPrimaryCustomerModel viewPrimaryCustomerModelFromJson(String str) => ViewPrimaryCustomerModel.fromJson(json.decode(str));

String viewPrimaryCustomerModelToJson(ViewPrimaryCustomerModel data) => json.encode(data.toJson());

class ViewPrimaryCustomerModel {
  List<Message> message;

  ViewPrimaryCustomerModel({
    required this.message,
  });

  factory ViewPrimaryCustomerModel.fromJson(Map<String, dynamic> json) => ViewPrimaryCustomerModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  dynamic name;
  dynamic series;
  dynamic customerName;
  dynamic customerType;
  dynamic customerGroup;
  dynamic territory;
  dynamic taxId;
  dynamic gstCategory;
  dynamic customerPrimaryAddress;
  dynamic mobileNo;
  dynamic route;
  dynamic emailId;
  dynamic image;

  Message({
    required this.name,
    required this.series,
    required this.customerName,
    required this.customerType,
    required this.customerGroup,
    required this.territory,
    required this.taxId,
    required this.gstCategory,
    required this.customerPrimaryAddress,
    required this.mobileNo,
    required this.route,
    required this.emailId,
    required this.image
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"],
    series: json["series"],
    customerName: json["customer_name"],
    customerType: json["customer_type"],
    customerGroup: json["customer_group"],
    territory: json["territory"],
    taxId: json["tax_id"],
    gstCategory: json["gst_category"],
    customerPrimaryAddress: json["customer_primary_address"],
    mobileNo: json["mobile_no"],
    route: json["route"],
    emailId: json["email_id"],
    image: json["image"]
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "series": series,
    "customer_name": customerName,
    "customer_type": customerType,
    "customer_group": customerGroup,
    "territory": territory,
    "tax_id": taxId,
    "gst_category": gstCategory,
    "customer_primary_address": customerPrimaryAddress,
    "mobile_no": mobileNo,
    "route": route,
    "email_id": emailId,
    "image": image
  };
}
