// To parse this JSON data, do
//
//     final attendanceModel = attendanceModelFromJson(jsonString);

import 'dart:convert';

AttendanceModel attendanceModelFromJson(String str) => AttendanceModel.fromJson(json.decode(str));

String attendanceModelToJson(AttendanceModel data) => json.encode(data.toJson());

class AttendanceModel {
    List<Datum> message;

    AttendanceModel({
        required this.message,
    });

    factory AttendanceModel.fromJson(Map<String, dynamic> json) => AttendanceModel(
        message: List<Datum>.from(json["message"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Datum {
    String name;
    String employeeId;
    String employeeName;
    DateTime attendanceDate;
    int year;
    String status;
    String month;

    Datum({
        required this.name,
        required this.employeeId,
        required this.employeeName,
        required this.attendanceDate,
        required this.year,
        required this.status,
        required this.month,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"],
        employeeId: json["employee_id"],
        employeeName: json["employee_name"],
        attendanceDate: DateTime.parse(json["attendance_date"]),
        year: json["year"],
        status:json["status"]!,
        month: json["month"]!,
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "employee_id": employeeId,
        "employee_name": employeeName,
        "attendance_date": "${attendanceDate.year.toString().padLeft(4, '0')}-${attendanceDate.month.toString().padLeft(2, '0')}-${attendanceDate.day.toString().padLeft(2, '0')}",
        "year": year,
        "status": status,
        "month": month,
    };
}

