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
  String item;
  String taxCategory;
  String itemTaxTemplate;
  List<TaxItem> items;

  TaxTemplateData({
    required this.item,
    required this.taxCategory,
    required this.itemTaxTemplate,
    required this.items,
  });

  factory TaxTemplateData.fromJson(Map<String, dynamic> json) =>
      TaxTemplateData(
        item: json["item"],
        taxCategory: json["tax_category"],
        itemTaxTemplate: json["item_tax_template"],
        items:
            List<TaxItem>.from(json["items"].map((x) => TaxItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "item": item,
        "tax_category": taxCategory,
        "item_tax_template": itemTaxTemplate,
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class TaxItem {
  String taxType;
  double taxRate;

  TaxItem({
    required this.taxType,
    required this.taxRate,
  });

  factory TaxItem.fromJson(Map<String, dynamic> json) => TaxItem(
        taxType: json["tax_type"],
        taxRate: json["tax_rate"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "tax_type": taxType,
        "tax_rate": taxRate,
      };
}
