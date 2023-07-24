import 'dart:convert';

LiveStocksModel liveStocksModelFromJson(String str) =>
    LiveStocksModel.fromJson(json.decode(str));

String liveStocksModelToJson(LiveStocksModel data) =>
    json.encode(data.toJson());

class LiveStocksModel {
  List<LiveStockData> message;

  LiveStocksModel({
    required this.message,
  });

  factory LiveStocksModel.fromJson(Map<String, dynamic> json) =>
      LiveStocksModel(
        message: List<LiveStockData>.from(
            json["message"].map((x) => LiveStockData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": List<dynamic>.from(message.map((x) => x.toJson())),
      };
}

class LiveStockData {
  String itemCode;
  int count;

  LiveStockData({
    required this.itemCode,
    required this.count,
  });

  factory LiveStockData.fromJson(Map<String, dynamic> json) => LiveStockData(
        itemCode: json["item_code"] ?? "No Data",
        count: json["actual_qty"] ?? "No Data",
      );

  Map<String, dynamic> toJson() => {
        "item_code": itemCode,
        "actual_qty": count,
      };
}
