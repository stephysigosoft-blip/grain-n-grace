// To parse this JSON data, do
//
//     final piechartModel = piechartModelFromJson(jsonString);

import 'dart:convert';

PiechartModel piechartModelFromJson(String str) => PiechartModel.fromJson(json.decode(str));

String piechartModelToJson(PiechartModel data) => json.encode(data.toJson());

class PiechartModel {
    List<Pie> message;

    PiechartModel({
        required this.message,
    });

    factory PiechartModel.fromJson(Map<String, dynamic> json) => PiechartModel(
        message: List<Pie>.from(json["message"].map((x) => Pie.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Pie {
    double grand_total;
    int year;
    String secondary_customer;
    String month;

    Pie({
        required this.grand_total,
        required this.year,
        required this.secondary_customer,
        required this.month
    });

    factory Pie.fromJson(Map<String, dynamic> json) => Pie(
        grand_total: json["grand_total"],
        year: json["year"],
        secondary_customer:  json["secondary_customer"],
        month: json["month"]
    );

    Map<String, dynamic> toJson() => {
        "grand_total": grand_total,
        "year": year,
        "secondary_customer": secondary_customer,
        "month": month

    };
}
