// To parse this JSON data, do
//
//     final taxTemplateModel = taxTemplateModelFromJson(jsonString);

import 'dart:convert';

TaxTemplateModel taxTemplateModelFromJson(String str) =>
    TaxTemplateModel.fromJson(json.decode(str));

String taxTemplateModelToJson(TaxTemplateModel data) =>
    json.encode(data.toJson());

class TaxTemplateModel {
  List<TaxTemplateData> message;

  TaxTemplateModel({
    required this.message,
  });

  factory TaxTemplateModel.fromJson(Map<String, dynamic> json) =>
      TaxTemplateModel(
        message: List<TaxTemplateData>.from(
            json["message"].map((x) => TaxTemplateData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class TaxTemplateData {
  String taxTemplate;
  List<TaxItem> items;

  TaxTemplateData({
    required this.taxTemplate,
    required this.items,
  });

  factory TaxTemplateData.fromJson(Map<String, dynamic> json) =>
      TaxTemplateData(
        taxTemplate: json["tax_template"],
        items:
            List<TaxItem>.from(json["items"].map((x) => TaxItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tax_template": taxTemplate,
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class TaxItem {
  String taxType;
  double taxRate;
  String itemCode;

  TaxItem({
    required this.taxType,
    required this.taxRate,
    required this.itemCode,
  });

  factory TaxItem.fromJson(Map<String, dynamic> json) => TaxItem(
        taxType: json["tax_type"],
        taxRate: json["tax_rate"]?.toDouble(),
        itemCode: json["item_code"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "tax_type": taxType,
        "tax_rate": taxRate,
        "item_code": itemCode,
      };
}
