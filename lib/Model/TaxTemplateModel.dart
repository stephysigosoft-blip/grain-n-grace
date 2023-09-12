// To parse this JSON data, do
//
//     final taxTemplateModel = taxTemplateModelFromJson(jsonString);

import 'dart:convert';

TaxTemplateModel taxTemplateModelFromJson(String str) =>
    TaxTemplateModel.fromJson(json.decode(str));

String taxTemplateModelToJson(TaxTemplateModel data) =>
    json.encode(data.toJson());

class TaxTemplateModel {
  List<TaxTemplate> message;

  TaxTemplateModel({
    required this.message,
  });

  factory TaxTemplateModel.fromJson(Map<String, dynamic> json) =>
      TaxTemplateModel(
        message: List<TaxTemplate>.from(
            json["message"].map((x) => TaxTemplate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class TaxTemplate {
  String title;
  List<Tax> tax;
  String itemTaxTemplate;
  String item;

  TaxTemplate({
    required this.title,
    required this.tax,
    required this.itemTaxTemplate,
    required this.item,
  });

  factory TaxTemplate.fromJson(Map<String, dynamic> json) => TaxTemplate(
        title: json["title"],
        tax: List<Tax>.from(json["tax"].map((x) => Tax.fromJson(x))),
        itemTaxTemplate: json["item_tax_template"],
        item: json["item"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "tax": List<dynamic>.from(tax.map((x) => x.toJson())),
        "item_tax_template": itemTaxTemplate,
        "item": item,
      };
}

class Tax {
  String taxType;
  double taxRate;

  Tax({
    required this.taxType,
    required this.taxRate,
  });

  factory Tax.fromJson(Map<String, dynamic> json) => Tax(
        taxType: json["tax_type"],
        taxRate: json["tax_rate"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "tax_type": taxType,
        "tax_rate": taxRate,
      };
}
