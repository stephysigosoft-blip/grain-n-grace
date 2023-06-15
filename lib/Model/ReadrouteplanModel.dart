// To parse this JSON data, do
//
//     final readrouteplanModel = readrouteplanModelFromJson(jsonString);

import 'dart:convert';

ReadrouteplanModel readrouteplanModelFromJson(String str) => ReadrouteplanModel.fromJson(json.decode(str));

String readrouteplanModelToJson(ReadrouteplanModel data) => json.encode(data.toJson());

class ReadrouteplanModel {
    List<Datum> data;

    ReadrouteplanModel({
        required this.data,
    });

    factory ReadrouteplanModel.fromJson(Map<String, dynamic> json) => ReadrouteplanModel(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    String name;
    DateTime creation;
    DateTime modified;
    String modifiedBy;
    String owner;
    int docstatus;
    String parent;
    String parentfield;
    String parenttype;
    int idx;
    DateTime date;
    String route;

    Datum({
        required this.name,
        required this.creation,
        required this.modified,
        required this.modifiedBy,
        required this.owner,
        required this.docstatus,
        required this.parent,
        required this.parentfield,
        required this.parenttype,
        required this.idx,
        required this.date,
        required this.route,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"],
        creation: DateTime.parse(json["creation"]),
        modified: DateTime.parse(json["modified"]),
        modifiedBy: json["modified_by"],
        owner: json["owner"],
        docstatus: json["docstatus"],
        parent: json["parent"],
        parentfield: json["parentfield"],
        parenttype: json["parenttype"],
        idx: json["idx"],
        date: DateTime.parse(json["date"]),
        route: json["route"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "creation": creation.toIso8601String(),
        "modified": modified.toIso8601String(),
        "modified_by": modifiedBy,
        "owner": owner,
        "docstatus": docstatus,
        "parent":parent,
        "parentfield":parentfield,
        "parenttype":parenttype,
        "idx": idx,
        "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "route": route,
    };
}

