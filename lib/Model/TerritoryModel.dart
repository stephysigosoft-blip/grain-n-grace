// To parse this JSON data, do
//
//     final dropDownModel = dropDownModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

DropDownModel dropDownModelFromJson(String str) => DropDownModel.fromJson(json.decode(str));

String dropDownModelToJson(DropDownModel data) => json.encode(data.toJson());

class DropDownModel {
  List<Datum> data;

  DropDownModel({
    required this.data,
  });

  factory DropDownModel.fromJson(Map<String, dynamic> json) => DropDownModel(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String name;

  Datum({
    required this.name,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
  };
}
