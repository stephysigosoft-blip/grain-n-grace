// To parse this JSON data, do
//
//     final chefPerfomaceModel = chefPerfomaceModelFromJson(jsonString);

import 'dart:convert';

ChefPerfomaceModel chefPerfomaceModelFromJson(String str) =>
    ChefPerfomaceModel.fromJson(json.decode(str));

String chefPerfomaceModelToJson(ChefPerfomaceModel data) =>
    json.encode(data.toJson());

class ChefPerfomaceModel {
  List<ChefData> message;

  ChefPerfomaceModel({
    required this.message,
  });

  factory ChefPerfomaceModel.fromJson(Map<String, dynamic> json) =>
      ChefPerfomaceModel(
        message: List<ChefData>.from(
            json["message"].map((x) => ChefData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class ChefData {
  String chefName;
  int positiveFeedback;
  int noResponse;
  int negativeFeedback;

  ChefData({
    required this.chefName,
    required this.positiveFeedback,
    required this.noResponse,
    required this.negativeFeedback,
  });

  factory ChefData.fromJson(Map<String, dynamic> json) => ChefData(
        chefName: json["chef_name"],
        positiveFeedback: json["positive_feedback"],
        noResponse: json["no_response"],
        negativeFeedback: json["negative_feedback"],
      );

  Map<String, dynamic> toJson() => {
        "chef_name": chefName,
        "positive_feedback": positiveFeedback,
        "no_response": noResponse,
        "negative_feedback": negativeFeedback,
      };
}
