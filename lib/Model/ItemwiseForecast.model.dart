// To parse this JSON data, do
//
//     final itemForecastModel = itemForecastModelFromJson(jsonString);

import 'dart:convert';

ItemForecastModel itemForecastModelFromJson(String str) => ItemForecastModel.fromJson(json.decode(str));

String itemForecastModelToJson(ItemForecastModel data) => json.encode(data.toJson());

class ItemForecastModel {
    List<Forecastdata> message;

    ItemForecastModel({
        required this.message,
    });

    factory ItemForecastModel.fromJson(Map<String, dynamic> json) => ItemForecastModel(
        message: List<Forecastdata>.from(json["message"].map((x) => Forecastdata.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Forecastdata {
    String state;
    String reportTo;
    String? salesPerson;
    String? itemCode;
    String? itemName;
    double? forecastQty;
    double? achievedQuantity;
    String? variance;

    Forecastdata({
        required this.state,
        required this.reportTo,
        required this.salesPerson,
        required this.itemCode,
        required this.itemName,
        required this.forecastQty,
        required this.achievedQuantity,
        required this.variance,
    });

    factory Forecastdata.fromJson(Map<String, dynamic> json) => Forecastdata(
        state: json["state"],
        reportTo: json["report_to"],
        salesPerson: json["sales_person"],
        itemCode: json["item_code"],
        itemName: json["item_name"],
        forecastQty: json["forecast_qty"],
        achievedQuantity: json["achieved_quantity"],
        variance: json["variance"],
    );

    Map<String, dynamic> toJson() => {
        "state": state,
        "report_to": reportTo,
        "sales_person": salesPerson,
        "item_code": itemCode,
        "item_name": itemName,
        "forecast_qty": forecastQty,
        "achieved_quantity": achievedQuantity,
        "variance": variance,
    };
}
