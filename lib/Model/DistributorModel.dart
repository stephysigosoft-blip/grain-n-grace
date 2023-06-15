// To parse this JSON data, do
//
//     final distributorModel = distributorModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

DistributorModel distributorModelFromJson(String str) => DistributorModel.fromJson(json.decode(str));

String distributorModelToJson(DistributorModel data) => json.encode(data.toJson());

class DistributorModel {
  List<Datum> data;

  DistributorModel({
    required this.data,
  });

  factory DistributorModel.fromJson(Map<String, dynamic> json) => DistributorModel(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String customerName;

  Datum({
    required this.customerName,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    customerName: json["customer_name"],
  );

  Map<String, dynamic> toJson() => {
    "customer_name": customerName,
  };
}
