import 'dart:convert';

LiveStocksModel liveStocksFromJson(String str) =>
    LiveStocksModel.fromJson(json.decode(str));

String liveStocksToJson(LiveStocksModel data) => json.encode(data.toJson());

class LiveStocksModel {
  List<LiveStockData> data;

  LiveStocksModel({
    required this.data,
  });

  factory LiveStocksModel.fromJson(Map<String, dynamic> json) =>
      LiveStocksModel(
        data: List<LiveStockData>.from(
            json["data"].map((x) => LiveStockData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class LiveStockData {
  String itemCode;
  double actualQty;

  LiveStockData({
    required this.itemCode,
    required this.actualQty,
  });

  factory LiveStockData.fromJson(Map<String, dynamic> json) => LiveStockData(
        itemCode: json["item_code"],
        actualQty: json["actual_qty"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "item_code": itemCode,
        "actual_qty": actualQty,
      };
}
