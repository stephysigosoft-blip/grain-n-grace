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
  String totalDemoScheduled;
  String totalDemoDone;
  String feedback;
  String percentageOfAchievement;

  ChefData({
    required this.chefName,
    required this.totalDemoScheduled,
    required this.totalDemoDone,
    required this.feedback,
    required this.percentageOfAchievement,
  });

  factory ChefData.fromJson(Map<String, dynamic> json) => ChefData(
        chefName: json["chef_name"],
        totalDemoScheduled: json["positive_feedback"].toString(),
        totalDemoDone: json["no_response"].toString(),
        feedback: json["negative_feedback"].toString(),
        percentageOfAchievement: json["negative_feedback"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "chef_name": chefName,
        "positive_feedback": totalDemoScheduled,
        "no_response": totalDemoDone,
        "negative_feedback": feedback,
        "negative_feedback3": percentageOfAchievement,
      };
}
