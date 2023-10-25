// To parse this JSON data, do
//
//     final budgetModel = budgetModelFromJson(jsonString);

import 'dart:convert';

BudgetModel budgetModelFromJson(String str) => BudgetModel.fromJson(json.decode(str));

String budgetModelToJson(BudgetModel data) => json.encode(data.toJson());

class BudgetModel {
    List<Message> message;

    BudgetModel({
        required this.message,
    });

    factory BudgetModel.fromJson(Map<String, dynamic> json) => BudgetModel(
        message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Message {
    double achieved;
    String salesPerson;
    String reportTo;
    dynamic state;
    double target;
    double variance;

    Message({
        required this.achieved,
        required this.salesPerson,
        required this.reportTo,
        required this.state,
        required this.target,
        required this.variance,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        achieved: json["achieved"]?.toDouble(),
        salesPerson: json["sales_person"],
        reportTo: json["report_to"],
        state: json["state"],
        target: json["target"],
        variance: json["variance"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "achieved": achieved,
        "sales_person": salesPerson,
        "report_to": reportTo,
        "state": state,
        "target": target,
        "variance": variance,
    };
}
