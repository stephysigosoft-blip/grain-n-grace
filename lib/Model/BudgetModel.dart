// To parse this JSON data, do
//
//     final budgetModel = budgetModelFromJson(jsonString);

import 'dart:convert';

BudgetModel budgetModelFromJson(String str) => BudgetModel.fromJson(json.decode(str));

String budgetModelToJson(BudgetModel data) => json.encode(data.toJson());

class BudgetModel {
    List<Budgetdata> message;

    BudgetModel({
        required this.message,
    });

    factory BudgetModel.fromJson(Map<String, dynamic> json) => BudgetModel(
        message: List<Budgetdata>.from(json["message"].map((x) => Budgetdata.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Budgetdata {
    double achieved;
    String salesPerson;
    String reportTo;
    dynamic state;
    double target;
    double variance;

    Budgetdata({
        required this.achieved,
        required this.salesPerson,
        required this.reportTo,
        required this.state,
        required this.target,
        required this.variance,
    });

    factory Budgetdata.fromJson(Map<String, dynamic> json) => Budgetdata(
        achieved: json["achieved"]?.toDouble(),
        salesPerson: json["sales_person"],
        reportTo: json["report_to"],
        state: json["state"]??"",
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
