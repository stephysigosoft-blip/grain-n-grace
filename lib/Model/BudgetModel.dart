// To parse this JSON data, do
//
//     final budgetModel = budgetModelFromJson(jsonString);

import 'package:meta/meta.dart';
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
  dynamic name;
  dynamic fiscalYear;
  dynamic targetAmount;
  dynamic itemGroup;

  Message({
    required this.name,
    required this.fiscalYear,
    required this.targetAmount,
    required this.itemGroup,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"],
    fiscalYear: json["fiscal_year"],
    targetAmount: json["target_amount"],
    itemGroup: json["item_group"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "fiscal_year": fiscalYear,
    "target_amount": targetAmount,
    "item_group": itemGroup,
  };
}

// enum FiscalYear {
//   THE_20212022,
//   THE_20222023,
//   THE_20232024
// }
//
// final fiscalYearValues = EnumValues({
//   "2021-2022": FiscalYear.THE_20212022,
//   "2022-2023": FiscalYear.THE_20222023,
//   "2023-2024": FiscalYear.THE_20232024
// });
//
// enum ItemGroup {
//   ALL_SELLING_ITEMS,
//   CAN,
//   FINISHED_GOODS
// }
//
// final itemGroupValues = EnumValues({
//   "All Selling Items": ItemGroup.ALL_SELLING_ITEMS,
//   "Can": ItemGroup.CAN,
//   "Finished Goods": ItemGroup.FINISHED_GOODS
// });
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }
