// To parse this JSON data, do
//
//     final piechartModel = piechartModelFromJson(jsonString);

import 'dart:convert';

PiechartModel piechartModelFromJson(String str) => PiechartModel.fromJson(json.decode(str));

String piechartModelToJson(PiechartModel data) => json.encode(data.toJson());

class PiechartModel {
    List<Message> message;

    PiechartModel({
        required this.message,
    });

    factory PiechartModel.fromJson(Map<String, dynamic> json) => PiechartModel(
        message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Message {
    int total;

    Message({
        required this.total,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
    };
}
