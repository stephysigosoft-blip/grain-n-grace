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
          message: json["message"] != null
              ? List<TaxTemplateData>.from(
            json["message"].map((x) => x != null ? TaxTemplateData.fromJson(x) : null),
          )
              : [],
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class TaxTemplateData {
  String accountHead;
  String chargeType;
  String taxTemplate;
  String error;
  bool success;

  List<Tax> taxes;

  TaxTemplateData({
    this.accountHead = '',
    this.chargeType = '',
    required this.taxTemplate,
    required this.taxes,
    required this.error,
    required this.success
  });

  factory TaxTemplateData.fromJson(Map<String, dynamic> json) =>
      TaxTemplateData(
        accountHead: json['account_head'] ?? "",
        chargeType: json['charge_type'] ?? "",
        taxTemplate: json["tax_template"]??"",
          error:json['error']??"",
          success:json['success']??false,
        taxes: json["taxes"] != null
            ? List<Tax>.from(
          json["taxes"].map((x) => x != null ? Tax.fromJson(x) : null),
        )
            : [],

      );

  Map<String, dynamic> toJson() => {
        'account_head': accountHead,
        'charge_type': chargeType,
        "tax_template": taxTemplate,
         'error':error,
        'success':success,
         "taxes": taxes != null
        ? List<dynamic>.from(taxes.map((x) => x != null ? x.toJson() : null))
        : [],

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
