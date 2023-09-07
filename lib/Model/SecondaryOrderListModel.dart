import 'dart:convert';

SecondaryOrderListModel secondaryOrderListModelFromJson(String str) =>
    SecondaryOrderListModel.fromJson(json.decode(str));

String secondaryOrderListModelToJson(SecondaryOrderListModel data) =>
    json.encode(data.toJson());

class SecondaryOrderListModel {
  List<SecondaryOrderListData> message;

  SecondaryOrderListModel({
    required this.message,
  });

  factory SecondaryOrderListModel.fromJson(Map<String, dynamic> json) =>
      SecondaryOrderListModel(
        message:
            List<SecondaryOrderListData>.from(json["message"].map((x) => SecondaryOrderListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class SecondaryOrderListData {
  String name;
  String customer;
  String customerName;
  String secondaryCustomer;
  DateTime transactionDate;
  String year;
  String itemCode;
  String itemName;
  String qty;
  String finalAmount;
  String month;

  SecondaryOrderListData({
    required this.name,
    required this.customer,
    required this.customerName,
    required this.secondaryCustomer,
    required this.transactionDate,
    required this.year,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.finalAmount,
    required this.month,
  });

  factory SecondaryOrderListData.fromJson(Map<String, dynamic> json) => SecondaryOrderListData(
        name: json["name"],
        customer: json["customer"],
        customerName: json["customer_name"],
        secondaryCustomer: json["secondary_customer"],
        transactionDate: DateTime.parse(json["transaction_date"]),
        year: json["year"].toString(),
        itemCode: json["item_code"],
        itemName: json["item_name"],
        qty: json["qty"].toString(),
        finalAmount: json["final_amount"].toString(),
        month: json["month"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "customer": customer,
        "customer_name": customerName,
        "secondary_customer": secondaryCustomer,
        "transaction_date":
            "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
        "year": year,
        "item_code": itemCode,
        "item_name": itemName,
        "qty": qty,
        "final_amount": finalAmount,
        "month": month,
      };
}
