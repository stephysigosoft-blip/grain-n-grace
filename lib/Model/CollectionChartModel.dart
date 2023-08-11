// To parse this JSON data, do
//
//     final collectionchartModel = collectionchartModelFromJson(jsonString);

import 'dart:convert';

CollectionchartModel collectionchartModelFromJson(String str) => CollectionchartModel.fromJson(json.decode(str));

String collectionchartModelToJson(CollectionchartModel data) => json.encode(data.toJson());

class CollectionchartModel {
    List<Collection> message;

    CollectionchartModel({
        required this.message,
    });

    factory CollectionchartModel.fromJson(Map<String, dynamic> json) => CollectionchartModel(
        message: List<Collection>.from(json["message"].map((x) => Collection.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Collection {
    String customer;
    String customerName;
    int year;
    double paidAmount;
    String mode;
    String month;

    Collection({
        required this.customer,
        required this.customerName,
        required this.year,
        required this.paidAmount,
        required this.mode,
        required this.month,
    });

    factory Collection.fromJson(Map<String, dynamic> json) => Collection(
        customer: json["customer"],
        customerName: json["customer_name"],
        year: json["year"],
        paidAmount: json["paid_amount"],
        mode: json["mode"],
        month: json["month"],
    );

    Map<String, dynamic> toJson() => {
        "customer": customer,
        "customer_name": customerName,
        "year": year,
        "paid_amount": paidAmount,
        "mode": mode,
        "month": month,
    };
}
