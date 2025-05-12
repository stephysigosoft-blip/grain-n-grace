// To parse this JSON data, do
//
//     final viewExpenseReimbursementModel = viewExpenseReimbursementModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ViewExpenseReimbursementModel viewExpenseReimbursementModelFromJson(
        String str) =>
    ViewExpenseReimbursementModel.fromJson(json.decode(str));

String viewExpenseReimbursementModelToJson(
        ViewExpenseReimbursementModel data) =>
    json.encode(data.toJson());

class ViewExpenseReimbursementModel {
  final List<Message> message;

  ViewExpenseReimbursementModel({
    required this.message,
  });

  factory ViewExpenseReimbursementModel.fromJson(Map<String, dynamic> json) =>
      ViewExpenseReimbursementModel(
        message:
            List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class Message {

  final dynamic postingDate;
  final dynamic grandTotal;
  final dynamic approvalStatus;
  final dynamic claimId;
  final  dynamic expenseDate;

  Message({
    required this.postingDate,
    required this.grandTotal,
    required this.approvalStatus,
    required this.claimId,
    required this.expenseDate,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        postingDate: DateTime.parse(json["posting_date"]),
        grandTotal: json["grand_total"],
        approvalStatus: json["approval_status"],
          claimId: json["claim_id"],
        expenseDate: DateTime.parse(json["expense_date"]),
      );

  Map<String, dynamic> toJson() => {
        "posting_date":
            "${postingDate.year.toString().padLeft(4, '0')}-${postingDate.month.toString().padLeft(2, '0')}-${postingDate.day.toString().padLeft(2, '0')}",
        "grand_total": grandTotal,
        "approval_status": approvalStatus,
           "claim_id":claimId,
        "expense_date":
            "${expenseDate.year.toString().padLeft(4, '0')}-${expenseDate.month.toString().padLeft(2, '0')}-${expenseDate.day.toString().padLeft(2, '0')}",
      };
}
