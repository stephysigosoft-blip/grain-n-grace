// To parse this JSON data, do
//
//     final leaveApplicationModel = leaveApplicationModelFromJson(jsonString);

import 'dart:convert';

LeaveApplicationModel leaveApplicationModelFromJson(String str) => LeaveApplicationModel.fromJson(json.decode(str));

String leaveApplicationModelToJson(LeaveApplicationModel data) => json.encode(data.toJson());

class LeaveApplicationModel {
    List<Datum> data;

    LeaveApplicationModel({
        required this.data,
    });

    factory LeaveApplicationModel.fromJson(Map<String, dynamic> json) => LeaveApplicationModel(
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
    String employee;
    String employeeName;
    String leaveType;
    String department;
    double leaveBalance;
    DateTime fromDate;
    DateTime toDate;
    int halfDay;
    DateTime? halfDayDate;
    double totalLeaveDays;
    String? description;
    String? leaveApprover;
    String? leaveApproverName;
    String status;
    dynamic salarySlip;
    DateTime postingDate;
    int followViaEmail;
    String? color;
    String company;
    String letterHead;
    dynamic amendedFrom;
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
        this.parent,
        this.parentfield,
        this.parenttype,
        required this.idx,
        required this.namingSeries,
        required this.employee,
        required this.employeeName,
        required this.leaveType,
        required this.department,
        required this.leaveBalance,
        required this.fromDate,
        required this.toDate,
        required this.halfDay,
        this.halfDayDate,
        required this.totalLeaveDays,
        this.description,
        this.leaveApprover,
        this.leaveApproverName,
        required this.status,
        this.salarySlip,
        required this.postingDate,
        required this.followViaEmail,
        this.color,
        required this.company,
        required this.letterHead,
        this.amendedFrom,
        this.userTags,
        this.comments,
        this.assign,
        this.likedBy,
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
        employee: json["employee"],
        employeeName: json["employee_name"],
        leaveType:json["leave_type"],
        department: json["department"],
        leaveBalance: json["leave_balance"]?.toDouble(),
        fromDate: DateTime.parse(json["from_date"]),
        toDate: DateTime.parse(json["to_date"]),
        halfDay: json["half_day"],
        halfDayDate: json["half_day_date"] == null ? null : DateTime.parse(json["half_day_date"]),
        totalLeaveDays: json["total_leave_days"]?.toDouble(),
        description: json["description"],
        leaveApprover: json["leave_approver"],
        leaveApproverName: json["leave_approver_name"],
        status: json["status"],
        salarySlip: json["salary_slip"],
        postingDate: DateTime.parse(json["posting_date"]),
        followViaEmail: json["follow_via_email"],
        color: json["color"],
        company: json["company"],
        letterHead:json["letter_head"],
        amendedFrom: json["amended_from"],
        userTags: json["_user_tags"],
        comments: json["_comments"],
        assign: json["_assign"],
        likedBy: json["_liked_by"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "creation": creation.toIso8601String(),
        "modified": modified.toIso8601String(),
        "modified_by":modifiedBy,
        "owner": owner,
        "docstatus": docstatus,
        "parent": parent,
        "parentfield": parentfield,
        "parenttype": parenttype,
        "idx": idx,
        "naming_series": namingSeries,
        "employee": employee,
        "employee_name": employeeName,
        "leave_type": leaveType,
        "department": department,
        "leave_balance": leaveBalance,
        "from_date": "${fromDate.year.toString().padLeft(4, '0')}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
        "to_date": "${toDate.year.toString().padLeft(4, '0')}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
        "half_day": halfDay,
        "half_day_date": "${halfDayDate!.year.toString().padLeft(4, '0')}-${halfDayDate!.month.toString().padLeft(2, '0')}-${halfDayDate!.day.toString().padLeft(2, '0')}",
        "total_leave_days": totalLeaveDays,
        "description": description,
        "leave_approver": leaveApprover,
        "leave_approver_name": leaveApproverName,
        "status": status,
        "salary_slip": salarySlip,
        "posting_date": "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
        "follow_via_email": followViaEmail,
        "color": color,
        "company": company,
        "letter_head": letterHead,
        "amended_from": amendedFrom,
        "_user_tags": userTags,
        "_comments": comments,
        "_assign": assign,
        "_liked_by": likedBy,
    };
}

