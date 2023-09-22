// // To parse this JSON data, do
// //
// //     final employeeModel = employeeModelFromJson(jsonString);

// import 'dart:convert';

// EmployeeModel employeeModelFromJson(String str) => EmployeeModel.fromJson(json.decode(str));

// String employeeModelToJson(EmployeeModel data) => json.encode(data.toJson());

// class EmployeeModel {
//     List<Datum> data;

//     EmployeeModel({
//         required this.data,
//     });

//     factory EmployeeModel.fromJson(Map<String, dynamic> json) => EmployeeModel(
//         data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
//     );

//     Map<String, dynamic> toJson() => {
//         "data": List<dynamic>.from(data.map((x) => x.toJson())),
//     };
// }

// class Datum {
//     String name;
//     String employeeName;

//     Datum({
//         required this.name,
//         required this.employeeName,
//     });

//     factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//         name: json["name"],
//         employeeName: json["employee_name"],
//     );

//     Map<String, dynamic> toJson() => {
//         "name": name,
//         "employee_name": employeeName,
//     };
// }
