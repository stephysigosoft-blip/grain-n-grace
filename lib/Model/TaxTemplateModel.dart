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
  String accountHead;
  String chargeType;
  String taxTemplate;
  List<Tax> taxes;

  TaxTemplateData({
    this.accountHead = '',
    this.chargeType = '',
    required this.taxTemplate,
    required this.taxes,
  });

  factory TaxTemplateData.fromJson(Map<String, dynamic> json) =>
      TaxTemplateData(
        accountHead: json['account_head'] ?? "",
        chargeType: json['charge_type'] ?? "",
        taxTemplate: json["tax_template"]??"",
        taxes: List<Tax>.from(json["taxes"].map((x) => Tax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'account_head': accountHead,
        'charge_type': chargeType,
        "tax_template": taxTemplate,
        "taxes": List<dynamic>.from(taxes.map((x) => x.toJson())),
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
        taxType: json["tax_type"]??"",
        taxRate: json["tax_rate"] == null ? 0.0 : json["tax_rate"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "tax_type": taxType,
        "tax_rate": taxRate,
      };
}

class TaxTemplateTotal {
  final String taxTitle;
  final List<double> taxRate;
  TaxTemplateTotal(this.taxRate, this.taxTitle);
}
