// // To parse this JSON data, do
// //
// //     final productdemoitemmodel = productdemoitemmodelFromJson(jsonString);

// import 'dart:convert';

// Productdemoitemmodel productdemoitemmodelFromJson(String str) => Productdemoitemmodel.fromJson(json.decode(str));

// String productdemoitemmodelToJson(Productdemoitemmodel data) => json.encode(data.toJson());

// class Productdemoitemmodel {
//     List<Datum> data;

//     Productdemoitemmodel({
//         required this.data,
//     });

//     factory Productdemoitemmodel.fromJson(Map<String, dynamic> json) => Productdemoitemmodel(
//         data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
//     );

//     Map<String, dynamic> toJson() => {
//         "data": List<dynamic>.from(data.map((x) => x.toJson())),
//     };
// }

// class Datum {
//     String name;

//     Datum({
//         required this.name,
//     });

//     factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//         name: json["name"],
//     );

//     Map<String, dynamic> toJson() => {
//         "name": name,
//     };
// }
