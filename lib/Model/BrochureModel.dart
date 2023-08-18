// To parse this JSON data, do
//
//     final brochureModel = brochureModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

BrochureModel brochureModelFromJson(String str) => BrochureModel.fromJson(json.decode(str));

String brochureModelToJson(BrochureModel data) => json.encode(data.toJson());

class BrochureModel {
  List<Datum> data;

  BrochureModel({
    required this.data,
  });

  factory BrochureModel.fromJson(Map<String, dynamic> json) => BrochureModel(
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
  dynamic parent;
  dynamic parentfield;
  dynamic parenttype;
  int idx;
  String namingSeries;
  String brochure;
  int datumDefault;
  int disabled;
  dynamic userTags;
  dynamic comments;
  dynamic assign;
  dynamic likedBy;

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
    required this.namingSeries,
    required this.brochure,
    required this.datumDefault,
    required this.disabled,
    required this.userTags,
    required this.comments,
    required this.assign,
    required this.likedBy,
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
    namingSeries: json["naming_series"],
    brochure: json["brochure"],
    datumDefault: json["default"],
    disabled: json["disabled"],
    userTags: json["_user_tags"],
    comments: json["_comments"],
    assign: json["_assign"],
    likedBy: json["_liked_by"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "creation": creation.toIso8601String(),
    "modified": modified.toIso8601String(),
    "modified_by": modifiedBy,
    "owner": owner,
    "docstatus": docstatus,
    "parent": parent,
    "parentfield": parentfield,
    "parenttype": parenttype,
    "idx": idx,
    "naming_series": namingSeries,
    "brochure": brochure,
    "default": datumDefault,
    "disabled": disabled,
    "_user_tags": userTags,
    "_comments": comments,
    "_assign": assign,
    "_liked_by": likedBy,
  };
}
