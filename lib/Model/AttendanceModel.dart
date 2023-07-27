import 'dart:convert';

List<AttendanceModel> attendanceModelFromJson(String str) =>
    List<AttendanceModel>.from(
        json.decode(str).map((x) => AttendanceModel.fromJson(x)));

String attendanceModelToJson(List<AttendanceModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AttendanceModel {
  List<Datum> data;

  AttendanceModel({
    required this.data,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      AttendanceModel(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String name;
  DateTime attendanceDate;
  String status;

  Datum({
    required this.name,
    required this.attendanceDate,
    required this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"] ?? "", 
        attendanceDate: DateTime.parse(json["attendance_date"] ?? ""),
        status: json["status"] ?? "", 
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "attendance_date": attendanceDate.toIso8601String(), 
        "status": status,
      };
}
