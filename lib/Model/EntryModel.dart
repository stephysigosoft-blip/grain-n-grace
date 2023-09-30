// To parse this JSON data, do
//
//     final entryModel = entryModelFromJson(jsonString);

import 'dart:convert';

EntryModel entryModelFromJson(String str) => EntryModel.fromJson(json.decode(str));

String entryModelToJson(EntryModel data) => json.encode(data.toJson());

class EntryModel {
  List<Message> message;

  EntryModel({
    required this.message,
  });

  factory EntryModel.fromJson(Map<String, dynamic> json) => EntryModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  String name;
  String customerName;
  String? customerGroup;

  Message({
    required this.name,
    required this.customerName,
    required this.customerGroup,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"] == null ? "" : json["name"] ,
    customerName: json["customer_name"] == null ? "" : json["customer_name"],
    customerGroup: json["customer_group"] == null ? "" : json["customer_group"],
  );

  Map<String, dynamic> toJson() => {
    "name": name == null ? "" : name ,
    "customer_name": customerName == "null" ? "" : customerName,
    "customer_group": customerGroup == null ? "" : customerGroup,
  };
}
