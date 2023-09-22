// To parse this JSON data, do
//
//     final customerListModel = customerListModelFromJson(jsonString);

import 'dart:convert';

CustomerListModel customerListModelFromJson(String str) =>
    CustomerListModel.fromJson(json.decode(str));

String customerListModelToJson(CustomerListModel data) =>
    json.encode(data.toJson());

class CustomerListModel {
  List<CustomerListData> data;

  CustomerListModel({
    required this.data,
  });

  factory CustomerListModel.fromJson(Map<String, dynamic> json) =>
      CustomerListModel(
        data: List<CustomerListData>.from(
            json["data"].map((x) => CustomerListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class CustomerListData {
  String name;
  String territory;
  String primaryAddress;
  String customerName;
  String mobileNo;
  String customerPrimaryAddress;
  String customerGroup;
  String? customerPrimaryContact;

  CustomerListData({
    required this.name,
    required this.territory,
    required this.primaryAddress,
    required this.customerName,
    required this.mobileNo,
    required this.customerPrimaryAddress,
    required this.customerPrimaryContact,
    required this.customerGroup,
  });

  factory CustomerListData.fromJson(Map<String, dynamic> json) =>
      CustomerListData(
        name: json["name"],
        territory: json["territory"],
        primaryAddress: json["primary_address"] ?? "",
        customerName: json["customer_name"],
        mobileNo: json["mobile_no"] ?? "",
        customerGroup: json["customer_group"] ?? "",
        customerPrimaryAddress: json["customer_primary_address"] ?? "",
        customerPrimaryContact: json["customer_primary_contact"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "territory": territory,
        "primary_address": primaryAddress,
        "customer_name": customerName,
        "mobile_no": mobileNo,
        'customer_group': customerGroup,
        "customer_primary_address": customerPrimaryAddress,
        "customer_primary_contact": customerPrimaryContact,
      };
}
