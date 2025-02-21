class FetchThirdSalesOrderForEditingModel {
  final String? name;
  final DateTime? creation;
  final DateTime? modified;
  final String? modifiedBy;
  final String? owner;
  final int? docstatus;
  final String? title;
  final String? namingSeries;
  final String? customer;
  final String? customerName;
  final String? company;
  final DateTime? transactionDate;
  final DateTime? deliveryDate;
  final String? customerAddress;
  final String? addressDisplay;
  final String? contactPerson;
  final String? contactDisplay;
  final String? contactMobile;
  final String? contactEmail;
  final String? companyAddress;
  final String? companyAddressDisplay;
  final String? shippingAddressName;
  final String? shippingAddress;
  final String? customerGroup;
  final String? territory;
  final String? currency;
  final double? totalQty;
  final double? baseTotal;
  final double? baseNetTotal;
  final double? grandTotal;
  final String? paymentTermsTemplate;
  final String? tcName;
  final String? terms;
  final String? secondaryCustomer;
  final String? taxCategory;
  final List<SalesOrderItem>? items;

  FetchThirdSalesOrderForEditingModel({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.title,
    this.namingSeries,
    this.customer,
    this.customerName,
    this.company,
    this.transactionDate,
    this.deliveryDate,
    this.customerAddress,
    this.addressDisplay,
    this.contactPerson,
    this.contactDisplay,
    this.contactMobile,
    this.contactEmail,
    this.companyAddress,
    this.companyAddressDisplay,
    this.shippingAddressName,
    this.shippingAddress,
    this.customerGroup,
    this.territory,
    this.currency,
    this.totalQty,
    this.baseTotal,
    this.baseNetTotal,
    this.grandTotal,
    this.paymentTermsTemplate,
    this.tcName,
    this.terms,
    this.taxCategory,
    this.items,
    this.secondaryCustomer
  });

  factory FetchThirdSalesOrderForEditingModel.fromJson(Map<String, dynamic> json) {
    return FetchThirdSalesOrderForEditingModel(
      name: json['name'],
      creation: DateTime.parse(json['creation']),
      modified: DateTime.parse(json['modified']),
      modifiedBy: json['modified_by'],
      owner: json['owner'],
      docstatus: json['docstatus'],
      title: json['title'],
      namingSeries: json['naming_series'],
      customer: json['customer'],
      customerName: json['customer_name'],
      company: json['company'],
      transactionDate: DateTime.parse(json['transaction_date']),
      deliveryDate: DateTime.parse(json['delivery_date']),
      customerAddress: json['customer_address'],
      addressDisplay: json['address_display'],
      contactPerson: json['contact_person'],
      contactDisplay: json['contact_display'],
      contactMobile: json['contact_mobile'],
      contactEmail: json['contact_email'],
      companyAddress: json['company_address'],
      companyAddressDisplay: json['company_address_display'],
      shippingAddressName: json['shipping_address_name'],
      shippingAddress: json['shipping_address'],
      customerGroup: json['customer_group'],
      territory: json['territory'],
      currency: json['currency'],
      totalQty: json['total_qty'],
      baseTotal: json['base_total'],
      baseNetTotal: json['base_net_total'],
      grandTotal: json['grand_total'],
      paymentTermsTemplate: json['payment_terms_template'],
      tcName: json['tc_name'],
      terms: json['terms'],
      secondaryCustomer: json['secondary_customer'],
      taxCategory: json['tax_category'],
      items: (json['items'] as List<dynamic>)
          .map((item) => SalesOrderItem.fromJson(item))
          .toList(),
    );
  }
}

class SalesOrderItem {
  final String? name;
  final DateTime? creation;
  final DateTime? modified;
  final String? modifiedBy;
  final String? itemCode;
  final String? itemName;
  final double? qty;
  final double? rate;
  final double? amount;

  SalesOrderItem({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.itemCode,
    this.itemName,
    this.qty,
    this.rate,
    this.amount,
  });

  factory SalesOrderItem.fromJson(Map<String, dynamic> json) {
    return SalesOrderItem(
      name: json['name'],
      creation: DateTime.parse(json['creation']),
      modified: DateTime.parse(json['modified']),
      modifiedBy: json['modified_by'],
      itemCode: json['item_code'],
      itemName: json['item_name'],
      qty: json['qty'],
      rate: json['rate'],
      amount: json['amount'],
    );
  }
}
