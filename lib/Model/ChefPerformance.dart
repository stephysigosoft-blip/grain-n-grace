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
  String totalDemoScheduled;
  String totalDemoDone;
  String? feedback;
  String? percentageOfAchievement;

  ChefData({
    required this.totalDemoScheduled,
    required this.totalDemoDone,
    this.feedback,
    this.percentageOfAchievement,
  });

  factory ChefData.fromJson(Map<String, dynamic> json) => ChefData(
        totalDemoScheduled: json["total_demo_schedule"].toString(),
        totalDemoDone: json["total_demo_done"].toString(),
        feedback: json["feedback"] == null
            ? "No result"
            : json["feedback"].toString(),
        percentageOfAchievement: json["percentage"] == null
            ? 'No result'
            : json["percentage"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "total_demo_schedule": totalDemoScheduled,
        "total_demo_done": totalDemoDone,
        "feedback": feedback,
        "percentage": percentageOfAchievement,
      };
}
