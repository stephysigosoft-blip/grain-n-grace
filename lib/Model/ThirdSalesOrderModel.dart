class ThirdSalesOrderModel {
  final String? name;
  final String? customer;
  final String? secondaryCustomer;
  final String? thirdCustomer;
  final double? grandTotal;
  final double? discountAmount;
  final List<Item>? items;

  ThirdSalesOrderModel({
    this.name,
    this.customer,
    this.secondaryCustomer,
    this.thirdCustomer,
    this.grandTotal,
    this.discountAmount,
    this.items,
  });

  factory ThirdSalesOrderModel.fromJson(Map<String, dynamic> json) {
    return ThirdSalesOrderModel(
      name: json['name'] as String?,
      customer: json['customer'] as String?,
      secondaryCustomer: json['secondary_customer'] as String?,
      thirdCustomer: json['third_customer'] as String?,
      grandTotal: json['grand_total'] as double?,
      discountAmount: json['discount_amount'] as double?,
      items: (json['items'] as List<dynamic>?)?.map((e) => Item.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'customer': customer,
      'secondary_customer': secondaryCustomer,
      'third_customer': thirdCustomer,
      'grand_total': grandTotal,
      'discount_amount': discountAmount,
      'items': items?.map((e) => e.toJson()).toList(),
    };
  }
}

class Item {
  final String? itemCode;
  final String? itemName;
  final double? qty;
  final double? baseRate;
  final double? baseAmount;
  final double? discountAmount;
  final double? taxableValue;
  final double? igstAmount;
  final double? cgstAmount;
  final double? sgstAmount;
  final String? itemTaxTemplate;
  final double? tax;

  Item({
    this.itemCode,
    this.itemName,
    this.qty,
    this.baseRate,
    this.baseAmount,
    this.discountAmount,
    this.taxableValue,
    this.igstAmount,
    this.cgstAmount,
    this.sgstAmount,
    this.itemTaxTemplate,
    this.tax,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      itemCode: json['item_code'] as String?,
      itemName: json['item_name'] as String?,
      qty: json['qty'] as double?,
      baseRate: json['base_rate'] as double?,
      baseAmount: json['base_amount'] as double?,
      discountAmount: json['discount_amount'] as double?,
      taxableValue: json['taxable_value'] as double?,
      igstAmount: json['igst_amount'] as double?,
      cgstAmount: json['cgst_amount'] as double?,
      sgstAmount: json['sgst_amount'] as double?,
      itemTaxTemplate: json['item_tax_template'] as String?,
      tax: json['tax'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'item_code': itemCode,
      'item_name': itemName,
      'qty': qty,
      'base_rate': baseRate,
      'base_amount': baseAmount,
      'discount_amount': discountAmount,
      'taxable_value': taxableValue,
      'igst_amount': igstAmount,
      'cgst_amount': cgstAmount,
      'sgst_amount': sgstAmount,
      'item_tax_template': itemTaxTemplate,
      'tax': tax,
    };
  }
}
