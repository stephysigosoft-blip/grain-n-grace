// To parse this JSON data, do
//
//     final leaveTypeModel = leaveTypeModelFromJson(jsonString);

import 'dart:convert';

LeaveTypeModel leaveTypeModelFromJson(String str) => LeaveTypeModel.fromJson(json.decode(str));

String leaveTypeModelToJson(LeaveTypeModel data) => json.encode(data.toJson());

class LeaveTypeModel {
    List<Datas> data;

    LeaveTypeModel({
        required this.data,
    });

    factory LeaveTypeModel.fromJson(Map<String, dynamic> json) => LeaveTypeModel(
        data: List<Datas>.from(json["data"].map((x) => Datas.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datas {
    String name;

    Datas({
        required this.name,
    });

    factory Datas.fromJson(Map<String, dynamic> json) => Datas(
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
    };
}

