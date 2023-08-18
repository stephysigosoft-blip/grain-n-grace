// To parse this JSON data, do
//
//     final productdemofeedbackModel = productdemofeedbackModelFromJson(jsonString);

import 'dart:convert';

ProductdemofeedbackModel productdemofeedbackModelFromJson(String str) => ProductdemofeedbackModel.fromJson(json.decode(str));

String productdemofeedbackModelToJson(ProductdemofeedbackModel data) => json.encode(data.toJson());

class ProductdemofeedbackModel {
    List<Message> message;

    ProductdemofeedbackModel({
        required this.message,
    });

    factory ProductdemofeedbackModel.fromJson(Map<String, dynamic> json) => ProductdemofeedbackModel(
        message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
    };
}

class Message {
    String chefName;
    String primaryCustomer;
    String primaryCustomerName;
    String secondaryCustomer;
    String nameOfEndcustomer;
    DateTime date;
    String item;
    String itemName;
    String status;
    String feedback;

    Message({
        required this.chefName,
        required this.primaryCustomer,
        required this.primaryCustomerName,
        required this.secondaryCustomer,
        required this.nameOfEndcustomer,
        required this.date,
        required this.item,
        required this.itemName,
        required this.status,
        required this.feedback,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        chefName: json["chef_name"],
        primaryCustomer: json["primary_customer"],
        primaryCustomerName: json["primary_customer_name"],
        secondaryCustomer: json["secondary_customer"],
        nameOfEndcustomer: json["name_of_endcustomer"],
        date: DateTime.parse(json["date"]),
        item: json["item"],
        itemName: json["item_name"],
        status: json["status"],
        feedback: json["feedback"],
    );

    Map<String, dynamic> toJson() => {
        "chef_name": chefName,
        "primary_customer": primaryCustomer,
        "primary_customer_name": primaryCustomerName,
        "secondary_customer": secondaryCustomer,
        "name_of_endcustomer": nameOfEndcustomer,
        "date": date.toIso8601String(),
        "item": item,
        "item_name": itemName,
        "status": status,
        "feedback": feedback,
    };
}
