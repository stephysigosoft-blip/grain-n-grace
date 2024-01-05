// To parse this JSON data, do
//
//     final routeplanModel = routeplanModelFromJson(jsonString);

import 'dart:convert';

RouteplanModel routeplanModelFromJson(String str) =>
    RouteplanModel.fromJson(json.decode(str));

String routeplanModelToJson(RouteplanModel data) => json.encode(data.toJson());

class RouteplanModel {
  List<RoutPlan> message;

  RouteplanModel({
    required this.message,
  });

  factory RouteplanModel.fromJson(Map<String, dynamic> json) => RouteplanModel(
        message: List<RoutPlan>.from(
            json["message"].map((x) => RoutPlan.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class RoutPlan {
  String routePlanName;
  String nameOfAssociative;
  DateTime fromDate;
  DateTime toDate;
  DateTime createdDate;
  List<RoutePlan> routePlan;

  RoutPlan({
    required this.routePlanName,
    required this.nameOfAssociative,
    required this.fromDate,
    required this.toDate,
    required this.createdDate,
    required this.routePlan,
  });

  factory RoutPlan.fromJson(Map<String, dynamic> json) => RoutPlan(
        routePlanName: json["route_plan_name"] ?? "No route plan name",
        nameOfAssociative:
            json["name_of_associative"] ?? "No name of associate",
        fromDate: DateTime.parse(json["from_date"]),
        toDate: DateTime.parse(json["to_date"]),
        createdDate: DateTime.parse(json["created_date"]),
        routePlan: List<RoutePlan>.from(
            json["route_plan"].map((x) => RoutePlan.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "route_plan_name": routePlanName,
        "name_of_associative": nameOfAssociative,
        "from_date":
            "${fromDate.year.toString().padLeft(4, '0')}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
        "to_date":
            "${toDate.year.toString().padLeft(4, '0')}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
        "created_date":
            "${createdDate.year.toString().padLeft(4, '0')}-${createdDate.month.toString().padLeft(2, '0')}-${createdDate.day.toString().padLeft(2, '0')}",
        "route_plan": List<dynamic>.from(routePlan.map((x) => x.toJson())),
      };
}

class RoutePlan {
  DateTime? date;
  String route;

  RoutePlan({
    required this.date,
    required this.route,
  });

  factory RoutePlan.fromJson(Map<String, dynamic> json) => RoutePlan(
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        route: json["route"] ?? "No result",
      );

  Map<String, dynamic> toJson() => {
        "date":
            "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "route": route,
      };
}
