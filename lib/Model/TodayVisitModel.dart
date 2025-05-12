// To parse this JSON data, do
//
//     final todaysVisitModel = todaysVisitModelFromJson(jsonString);

import 'dart:convert';

TodaysVisitModel todaysVisitModelFromJson(String str) =>
    TodaysVisitModel.fromJson(json.decode(str));

String todaysVisitModelToJson(TodaysVisitModel data) =>
    json.encode(data.toJson());

class TodaysVisitModel {
  List<TodayVisitData> message;

  TodaysVisitModel({
    required this.message,
  });

  factory TodaysVisitModel.fromJson(Map<String, dynamic> json) =>
      TodaysVisitModel(
        message: List<TodayVisitData>.from(
            json["message"].map((x) => TodayVisitData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class TodayVisitData {
  String name;
  DateTime? date;
  String route;
  dynamic single;
  int joint;
  String? withWhom;
  String? customer;
  String? endcustomer;
  DateTime? starttime;
  DateTime? endtime;

  TodayVisitData({
    required this.name,
    required this.date,
    required this.route,
    required this.single,
    required this.joint,
    required this.withWhom,
    required this.customer,
    required this.endcustomer,
    required this.starttime,
    required this.endtime,
  });

  factory TodayVisitData.fromJson(Map<String, dynamic> json) => TodayVisitData(
        name: json["name"] ?? "No result",
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        route: json["route"] ?? "No result",
        single: json["single"] ?? "No result",
        joint: json["joint"] ?? "No result",
        withWhom: json["with_whom"] ?? "No result",
        customer: json["customer"] ?? "No result",
        endcustomer: json["endcustomer"] ?? "No result",
        starttime: json["starttime"] == null
            ? null
            : DateTime.parse(json["starttime"]),
        endtime:
            json["endtime"] == null ? null : DateTime.parse(json["endtime"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "date":
            "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "route": route,
        "single": single,
        "joint": joint,
        "with_whom": withWhom,
        "customer": customer,
        "endcustomer": endcustomer,
        "starttime": starttime?.toIso8601String(),
        "endtime": endtime?.toIso8601String(),
      };
}
