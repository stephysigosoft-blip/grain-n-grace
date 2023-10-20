// To parse this JSON data, do
//
//     final leaveBalanceModel = leaveBalanceModelFromJson(jsonString);

import 'dart:convert';

LeaveBalanceModel leaveBalanceModelFromJson(String str) => LeaveBalanceModel.fromJson(json.decode(str));

String leaveBalanceModelToJson(LeaveBalanceModel data) => json.encode(data.toJson());

class LeaveBalanceModel {
  List<Messages> message;

  LeaveBalanceModel({
    required this.message,
  });

  factory LeaveBalanceModel.fromJson(Map<String, dynamic> json) => LeaveBalanceModel(
    message: List<Messages>.from(json["message"].map((x) => Messages.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Messages {
  String employee;
  String employeeName;
  String leaveType;
  DateTime fromDate;
  DateTime toDate;
  int leaveBalance;

  Messages({
    required this.employee,
    required this.employeeName,
    required this.leaveType,
    required this.fromDate,
    required this.toDate,
    required this.leaveBalance,
  });

  factory Messages.fromJson(Map<String, dynamic> json) => Messages(
    employee: json["employee"],
    employeeName: json["employee_name"],
    leaveType: json["leave_type"],
    fromDate: DateTime.parse(json["from_date"]),
    toDate: DateTime.parse(json["to_date"]),
    leaveBalance: json["leave_balance"],
  );

  Map<String, dynamic> toJson() => {
    "employee": employee,
    "employee_name": employeeName,
    "leave_type": leaveType,
    "from_date": "${fromDate.year.toString().padLeft(4, '0')}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
    "to_date": "${toDate.year.toString().padLeft(4, '0')}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
    "leave_balance": leaveBalance,
  };
}
