// To parse this JSON data, do
//
//     final viewExpenseReimbursementModel = viewExpenseReimbursementModelFromJson(jsonString);

import 'dart:convert';

ViewExpensereport viewExpenseReimbursementModelFromJson(String str) => ViewExpensereport.fromJson(json.decode(str));

String viewExpenseReimbursementModelToJson(ViewExpensereport data) => json.encode(data.toJson());

class ViewExpensereport {
    List<Expence> message;

    ViewExpensereport({
        required this.message,
    });

    factory ViewExpensereport.fromJson(Map<String, dynamic> json) => ViewExpensereport(
        message: List<Expence>.from(json["message"].map((x) => Expence.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Expence {
    String employeeName;
    String hq;
    String designation;
    String distributorName;
    DateTime postingDate;
    double total;
    double amount;
    String? mode;
    String expenseType;
    double km;
    double fares;
    String? fromPlace;
    String? toPlace;

    Expence({
        required this.employeeName,
        required this.hq,
        required this.designation,
        required this.distributorName,
        required this.postingDate,
        required this.total,
        required this.amount,
        required this.mode,
        required this.expenseType,
        required this.km,
        required this.fares,
        required this.fromPlace,
        required this.toPlace,
    });

    factory Expence.fromJson(Map<String, dynamic> json) => Expence(
        employeeName: json["employee_name"],
        hq: json["hq"],
        designation: json["designation"],
        distributorName: json["distributor_name"],
        postingDate: DateTime.parse(json["posting_date"]),
        total: json["total"],
        amount: json["amount"],
        mode: json["mode"]??"",
        expenseType: json["expense_type"],
        km: json["KM"],
        fares: json["fares"],
        fromPlace: json["from_place"]??"",
        toPlace: json["to_place"]??"",
    );

    Map<String, dynamic> toJson() => {
        "employee_name": employeeName,
        "hq": hq,
        "designation": designation,
        "distributor_name": distributorName,
        "posting_date": "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
        "total": total,
        "amount": amount,
        "mode": mode,
        "expense_type": expenseType,
        "KM": km,
        "fares": fares,
        "from_place": fromPlace,
        "to_place": toPlace,
    };
}
