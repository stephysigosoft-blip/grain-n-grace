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
  String itemTaxTemplate;
  String item;

  TaxTemplate({
    required this.title,
    required this.itemTaxTemplate,
    required this.item,
  });

  factory TaxTemplate.fromJson(Map<String, dynamic> json) => TaxTemplate(
        title: json["title"],
        itemTaxTemplate: json["item_tax_template"],
        item: json["item"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "item_tax_template": itemTaxTemplate,
        "item": item,
      };
}
