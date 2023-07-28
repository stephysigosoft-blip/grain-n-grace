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
    double? grandTotal;
    int? year;
    String? secondaryCustomer;
    String? month;
    double? total;

    Pie({
        this.grandTotal,
        this.year,
        this.secondaryCustomer,
        this.month,
        this.total,
    });

    factory Pie.fromJson(Map<String, dynamic> json) => Pie(
        grandTotal: json["grand_total"]?.toDouble(),
        year: json["year"],
        secondaryCustomer: json["secondary_customer"],
        month: json["month"],
        total: json["total"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "grand_total": grandTotal,
        "year": year,
        "secondary_customer": secondaryCustomer,
        "month": month,
        "total": total,
    };
}
