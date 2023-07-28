// To parse this JSON data, do
//
//     final leaveReportmodel = leaveReportmodelFromJson(jsonString);

import 'dart:convert';

LeaveReportmodel leaveReportmodelFromJson(String str) => LeaveReportmodel.fromJson(json.decode(str));

String leaveReportmodelToJson(LeaveReportmodel data) => json.encode(data.toJson());

class LeaveReportmodel {
    List<Message> message;

    LeaveReportmodel({
        required this.message,
    });

    factory LeaveReportmodel.fromJson(Map<String, dynamic> json) => LeaveReportmodel(
        message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Message {
    String name;
    String employeeId;
    String employeeName;
    String leaveType;
    DateTime fromDate;
    DateTime toDate;
    String status;
    double totalLeaveDays;

    Message({
        required this.name,
        required this.employeeId,
        required this.employeeName,
        required this.leaveType,
        required this.fromDate,
        required this.toDate,
        required this.status,
        required this.totalLeaveDays,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        name: json["name"],
        employeeId: json["employee_id"],
        employeeName: json["employee_name"],
        leaveType:json["leave_type"],
        fromDate: DateTime.parse(json["from_date"]),
        toDate: DateTime.parse(json["to_date"]),
        status:json["status"],
        totalLeaveDays:json["total_leave_days"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "employee_id": employeeId,
        "employee_name": employeeName,
        "leave_type": leaveType,
        "from_date": "${fromDate.year.toString().padLeft(4, '0')}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
        "to_date": "${toDate.year.toString().padLeft(4, '0')}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
        "status": status,
        "total_leave_days": totalLeaveDays,
    };
}

