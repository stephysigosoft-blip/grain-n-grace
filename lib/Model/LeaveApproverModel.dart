// To parse this JSON data, do
//
//     final leaveApproverModel = leaveApproverModelFromJson(jsonString);

import 'dart:convert';

LeaveApproverModel leaveApproverModelFromJson(String str) => LeaveApproverModel.fromJson(json.decode(str));

String leaveApproverModelToJson(LeaveApproverModel data) => json.encode(data.toJson());

class LeaveApproverModel {
    List<LeaveApprovaldata> message;

    LeaveApproverModel({
        required this.message,
    });

    factory LeaveApproverModel.fromJson(Map<String, dynamic> json) => LeaveApproverModel(
        message: List<LeaveApprovaldata>.from(json["message"].map((x) => LeaveApprovaldata.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class LeaveApprovaldata {
    String employee;
    String employeeName;
    String userId;
    String leaveApproverId;
    String leaveApproverName;
    String email;
    String username;
    String department;
    double leavebalance;
 

    LeaveApprovaldata({
        required this.employee,
        required this.employeeName,
        required this.userId,
        required this.leaveApproverId,
        required this.leaveApproverName,
        required this.email,
        required this.username,
        required this.department,
        required this.leavebalance,
    });

    factory LeaveApprovaldata.fromJson(Map<String, dynamic> json) => LeaveApprovaldata(
        employee: json["employee"],
        employeeName: json["employee_name"],
        userId: json["user_id"],
        leaveApproverId: json["leave_approver_id"],
        leaveApproverName: json["leave_approver_name"],
        email: json["email"],
        username: json["username"],
        department: json["department"],
        leavebalance: json["leave_balance"]
    );

    Map<String, dynamic> toJson() => {
        "employee": employee,
        "employee_name": employeeName,
        "user_id": userId,
        "leave_approver_id": leaveApproverId,
        "leave_approver_name": leaveApproverName,
        "email": email,
        "username": username,
        "department":department,
        "leave_balance":leavebalance
    };
}
