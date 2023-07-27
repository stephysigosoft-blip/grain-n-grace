import 'dart:convert';

List<AttendanceModel> AttendanceModelFromJson(String str) =>
 List<AttendanceModel>.from(
  json.decode(str).map((x) => AttendanceModel.fromJson(x)));

String AttendanceModelToJson(List<AttendanceModel> data) =>
 json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AttendanceModel {
List<Datum> data;

AttendanceModel({
 required this.data,
});

factory AttendanceModel.fromJson(Map<String, dynamic> json) => AttendanceModel(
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
  name: json["name"]??"",
  attendanceDate: DateTime.parse(json["attendancedate"]),
  status: json["status"]??"",
 );

Map<String, dynamic> toJson() => {
  "name": name,
  "attendancedate":
   "${attendanceDate.year.toString().padLeft(4, '0')}-${attendanceDate.month.toString().padLeft(2, '0')}-${attendanceDate.day.toString().padLeft(2, '0')}",
  "status": status,
 };
}