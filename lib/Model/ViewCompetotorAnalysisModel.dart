// To parse this JSON data, do
//
//     final viewCompetotorAnalysisModel = viewCompetotorAnalysisModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ViewCompetotorAnalysisModel viewCompetotorAnalysisModelFromJson(String str) => ViewCompetotorAnalysisModel.fromJson(json.decode(str));

String viewCompetotorAnalysisModelToJson(ViewCompetotorAnalysisModel data) => json.encode(data.toJson());

class ViewCompetotorAnalysisModel {
  List<Message> message;

  ViewCompetotorAnalysisModel({
    required this.message,
  });

  factory ViewCompetotorAnalysisModel.fromJson(Map<String, dynamic> json) => ViewCompetotorAnalysisModel(
    message: List<Message>.from(json["message"].map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": List<dynamic>.from(message.map((x) => x.toJson())),
  };
}

class Message {
  String name;
  String companyName;
  String competitorName;
  String competitiveAdvantage;
  String targetMarket;
  String marketingStrategies;
  String competitotType;
  String productsAndServices;
  String pricingAndCosts;
  String competitorProductWiseOffTakeQuantity;
  String socialMediaPresence;
  dynamic docstatus;

  Message({
    required this.name,
    required this.companyName,
    required this.competitorName,
    required this.competitiveAdvantage,
    required this.targetMarket,
    required this.marketingStrategies,
    required this.competitotType,
    required this.productsAndServices,
    required this.pricingAndCosts,
    required this.competitorProductWiseOffTakeQuantity,
    required this.socialMediaPresence,
    required this.docstatus,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"],
    companyName: json["company_name"],
    competitorName: json["competitor_name"],
    competitiveAdvantage: json["competitive_advantage"],
    targetMarket: json["target_market"],
    marketingStrategies: json["marketing_strategies"],
    competitotType: json["competitot_type"],
    productsAndServices: json["products_and_services"],
    pricingAndCosts: json["pricing_and_costs"],
    competitorProductWiseOffTakeQuantity: json["competitor_product_wise_off_take_quantity"],
    socialMediaPresence: json["social_media_presence"],
      docstatus:json["docstatus"]
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "company_name": companyName,
    "competitor_name": competitorName,
    "competitive_advantage": competitiveAdvantage,
    "target_market": targetMarket,
    "marketing_strategies": marketingStrategies,
    "competitot_type": competitotType,
    "products_and_services": productsAndServices,
    "pricing_and_costs": pricingAndCosts,
    "competitor_product_wise_off_take_quantity": competitorProductWiseOffTakeQuantity,
    "social_media_presence": socialMediaPresence,
    "docstatus":docstatus
  };
}
