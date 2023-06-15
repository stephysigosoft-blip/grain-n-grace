// To parse this JSON data, do
//
//     final routeplanModel = routeplanModelFromJson(jsonString);

import 'dart:convert';

RouteplanModel routeplanModelFromJson(String str) => RouteplanModel.fromJson(json.decode(str));

String routeplanModelToJson(RouteplanModel data) => json.encode(data.toJson());

class RouteplanModel {
    List<Datum>? data;

    RouteplanModel({
        this.data,
    });

    factory RouteplanModel.fromJson(Map<String, dynamic> json) => RouteplanModel(
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    String? name;
    DateTime? creation;
    DateTime? modified;
    String? modifiedBy;
    String? owner;
    int? docstatus;
    dynamic parent;
    dynamic parentfield;
    dynamic parenttype;
    int? idx;
    String? nameOfAssociative;
    DateTime? fromDate;
    DateTime? createdDate;
    String? employeeName;
    DateTime? toDate;
    dynamic userTags;
    dynamic comments;
    dynamic assign;
    dynamic likedBy;

    Datum({
        this.name,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.owner,
        this.docstatus,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.idx,
        this.nameOfAssociative,
        this.fromDate,
        this.createdDate,
        this.employeeName,
        this.toDate,
        this.userTags,
        this.comments,
        this.assign,
        this.likedBy,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"],
        creation: json["creation"] == null ? null : DateTime.parse(json["creation"]),
        modified: json["modified"] == null ? null : DateTime.parse(json["modified"]),
        modifiedBy: json["modified_by"],
        owner: json["owner"],
        docstatus: json["docstatus"],
        parent: json["parent"],
        parentfield: json["parentfield"],
        parenttype: json["parenttype"],
        idx: json["idx"],
        nameOfAssociative: json["name_of_associative"],
        fromDate: json["from_date"] == null ? null : DateTime.parse(json["from_date"]),
        createdDate: json["created_date"] == null ? null : DateTime.parse(json["created_date"]),
        employeeName: json["employee_name"],
        toDate: json["to_date"] == null ? null : DateTime.parse(json["to_date"]),
        userTags: json["_user_tags"],
        comments: json["_comments"],
        assign: json["_assign"],
        likedBy: json["_liked_by"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "creation": creation?.toIso8601String(),
        "modified": modified?.toIso8601String(),
        "modified_by": modifiedBy,
        "owner": owner,
        "docstatus": docstatus,
        "parent": parent,
        "parentfield": parentfield,
        "parenttype": parenttype,
        "idx": idx,
        "name_of_associative": nameOfAssociative,
        "from_date": "${fromDate!.year.toString().padLeft(4, '0')}-${fromDate!.month.toString().padLeft(2, '0')}-${fromDate!.day.toString().padLeft(2, '0')}",
        "created_date": "${createdDate!.year.toString().padLeft(4, '0')}-${createdDate!.month.toString().padLeft(2, '0')}-${createdDate!.day.toString().padLeft(2, '0')}",
        "employee_name": employeeName,
        "to_date": "${toDate!.year.toString().padLeft(4, '0')}-${toDate!.month.toString().padLeft(2, '0')}-${toDate!.day.toString().padLeft(2, '0')}",
        "_user_tags": userTags,
        "_comments": comments,
        "_assign": assign,
        "_liked_by": likedBy,
    };
}
