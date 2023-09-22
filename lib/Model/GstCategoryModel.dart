// To parse this JSON data, do
//
//     final gstCategoryModel = gstCategoryModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

GstCategoryModel gstCategoryModelFromJson(String str) => GstCategoryModel.fromJson(json.decode(str));

String gstCategoryModelToJson(GstCategoryModel data) => json.encode(data.toJson());

class GstCategoryModel {
  List<String> message;

  GstCategoryModel({
    required this.message,
  });

  factory GstCategoryModel.fromJson(Map<String, dynamic> json) => GstCategoryModel(
    message: List<String>.from(json["message"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x)),
  };
}
