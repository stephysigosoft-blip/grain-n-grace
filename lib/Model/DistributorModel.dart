// To parse this JSON data, do
//
//     final distributorModel = distributorModelFromJson(jsonString);

import 'dart:convert';

DistributorModel distributorModelFromJson(String str) => DistributorModel.fromJson(json.decode(str));

String distributorModelToJson(DistributorModel data) => json.encode(data.toJson());

class DistributorModel {
  DistributorModelMessage message;

  DistributorModel({
    required this.message,
  });

  factory DistributorModel.fromJson(Map<String, dynamic> json) => DistributorModel(
    message: DistributorModelMessage.fromJson(json["message"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
  };
}

class DistributorModelMessage {
  bool success;
  List<MessageElement> message;

  DistributorModelMessage({
    required this.success,
    required this.message,
  });

  factory DistributorModelMessage.fromJson(Map<String, dynamic> json) => DistributorModelMessage(
    success: json["success"],
    message: List<MessageElement>.from(json["message"].map((x) => MessageElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class MessageElement {
  String customerName;
  String customerId;

  MessageElement({
    required this.customerName,
    required this.customerId
  });

  factory MessageElement.fromJson(Map<String, dynamic> json) => MessageElement(
    customerName: json["customer_name"],
    customerId: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "customer_name": customerName,
    "name": customerId,
  };
}
