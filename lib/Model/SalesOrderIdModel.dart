class SalesOrderIds {
  Message? message;

  SalesOrderIds({this.message});

  factory SalesOrderIds.fromJson(Map<String, dynamic> json) {
    return SalesOrderIds(
      message: json['message'] != null ? Message.fromJson(json['message']) : null,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'message': message?.toJson(),
    };
  }
}

class Message {
  bool? success;
  List<String>? salesOrders;

  Message({this.success, this.salesOrders});

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      success: json['success'] as bool?,
      salesOrders: (json['sales_orders'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'sales_orders': salesOrders,
    };
  }
}
