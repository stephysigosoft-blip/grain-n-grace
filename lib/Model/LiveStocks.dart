import 'dart:convert';

LiveStocks liveStocksFromJson(String str) =>
    LiveStocks.fromJson(json.decode(str));

String liveStocksToJson(LiveStocks data) => json.encode(data.toJson());

class LiveStocks {
  List<Datum> data;

  LiveStocks({
    required this.data,
  });

  factory LiveStocks.fromJson(Map<String, dynamic> json) => LiveStocks(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String itemCode;
  double actualQty;
  String stockUom;
  String warehouse;

  Datum({
    required this.itemCode,
    required this.actualQty,
    required this.stockUom,
    required this.warehouse,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        itemCode: json["item_code"],
        actualQty: json["actual_qty"]?.toDouble(),
        stockUom: json["stock_uom"],
        warehouse: json["warehouse"],
      );

  Map<String, dynamic> toJson() => {
        "item_code": itemCode,
        "actual_qty": actualQty,
        "stock_uom": stockUom,
        "warehouse": warehouse,
      };
}
