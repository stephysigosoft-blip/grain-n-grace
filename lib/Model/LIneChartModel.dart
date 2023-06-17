// To parse this JSON data, do
//
//     final lineChartModel = lineChartModelFromJson(jsonString);

import 'dart:convert';

LineChartModel lineChartModelFromJson(String str) => LineChartModel.fromJson(json.decode(str));

String lineChartModelToJson(LineChartModel data) => json.encode(data.toJson());

class LineChartModel {
    List<Message> message;

    LineChartModel({
        required this.message,
    });

    factory LineChartModel.fromJson(Map<String, dynamic> json) => LineChartModel(
        message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Message {
    String customer;
    String customerName;
    double grandTotal;
    String month;

    Message({
        required this.customer,
        required this.customerName,
        required this.grandTotal,
        required this.month,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        customer: json["customer"],
        customerName: json["customer_name"],
        grandTotal: json["grand_total"],
        month: json["month"],
    );

    Map<String, dynamic> toJson() => {
        "customer": customer,
        "customer_name": customerName,
        "grand_total": grandTotal,
        "month": month,
    };
}
