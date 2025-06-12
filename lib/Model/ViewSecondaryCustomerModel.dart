// To parse this JSON data, do
//
//     final viewSecondaryCustomerModel = viewSecondaryCustomerModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ViewSecondaryCustomerModel viewSecondaryCustomerModelFromJson(String str) =>
    ViewSecondaryCustomerModel.fromJson(json.decode(str));

String viewSecondaryCustomerModelToJson(ViewSecondaryCustomerModel data) =>
    json.encode(data.toJson());

class ViewSecondaryCustomerModel {
  List<Message1> message;

  ViewSecondaryCustomerModel({
    required this.message,
  });

  factory ViewSecondaryCustomerModel.fromJson(Map<String, dynamic> json) =>
      ViewSecondaryCustomerModel(
        message: List<Message1>.from(
            json["message"].map((x) => Message1.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class Message1 {
  dynamic name;
  dynamic customer;
  dynamic end_customer_id;
  dynamic endCustomer;
  dynamic route;
  dynamic shopAddress;
  dynamic mobileNo;
  dynamic uploadPhoto;
  dynamic email;
  dynamic primaryAddress;
  dynamic customerGroup;
  dynamic territory;
  dynamic taxId;
  dynamic gstCategory;
  dynamic state;

  Message1({
    required this.name,
    required this.customer,
    required this.end_customer_id,
    required this.endCustomer,
    required this.route,
    required this.shopAddress,
    required this.mobileNo,
    required this.uploadPhoto,
    required this.email,
    required this.primaryAddress,
    required this.customerGroup,
    required this.territory,
    required this.taxId,
    required this.gstCategory,
    required this.state,
  });

  factory Message1.fromJson(Map<String, dynamic> json) => Message1(
        name: json["customer_name"] ?? "",
        customer: json["customer"] ?? "",
        end_customer_id: json["end_customer_id"],
        endCustomer: json["end_customer"],
        route: json["route"],
        shopAddress: json["shop_address"] ?? "",
        mobileNo: json["mobile_no"] ?? "",
        uploadPhoto: json["upload_photo"] ?? "",
        email: json["email_id"] ?? "",
        primaryAddress: json["primary_address"] ?? "",
        customerGroup: json["customer_group"] ?? "",
        territory: json["territory"] ?? "",
        taxId: json["tax_id"] ?? "",
        gstCategory: json["gst_category"] ?? "",
        state: json["state"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "end_customer_id": end_customer_id,
        "end_customer": endCustomer,
        "route": route,
        "shop_address": shopAddress,
        "mobile_no": mobileNo,
        "upload_photo": uploadPhoto,
        "email_id": email,
        "primary_address": primaryAddress,
        "customer_group": customerGroup,
        "territory": territory,
        "tax_id": taxId,
        "gst_category": gstCategory,
        " state": state
      };
}
