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
    DateTime postingDate;
    double paidAmount;
    String mode;
    String month;

    Collection({
        required this.customer,
        required this.customerName,
        required this.postingDate,
        required this.paidAmount,
        required this.mode,
        required this.month,
    });

    factory Collection.fromJson(Map<String, dynamic> json) => Collection(
        customer: json["customer"]??"",
        customerName: json["customer_name"]??"",
        postingDate: DateTime.parse(json["posting_date"]),
        paidAmount: json["paid_amount"],
        mode: json["mode"],
        month: json["month"],
    );

    Map<String, dynamic> toJson() => {
        "customer": customer,
        "customer_name": customerName,
        "posting_date": "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
        "paid_amount": paidAmount,
        "mode": mode,
        "month": month,
    };
}
