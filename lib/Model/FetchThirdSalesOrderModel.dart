class FetchThirdSalesOrderForEditingModel {
  final dynamic name;
  final dynamic creation;
  final dynamic modified;
  final dynamic modifiedBy;
  final dynamic owner;
  final dynamic docstatus;
  final dynamic title;
  final dynamic namingSeries;
  final dynamic customer;
  final dynamic customerName;
  final dynamic company;
  final dynamic transactionDate;
  final dynamic deliveryDate;
  final dynamic customerAddress;
  final dynamic addressDisplay;
  final dynamic contactPerson;
  final dynamic contactDisplay;
  final dynamic contactMobile;
  final dynamic contactEmail;
  final dynamic companyAddress;
  final dynamic companyAddressDisplay;
  final dynamic shippingAddressName;
  final dynamic shippingAddress;
  final dynamic customerGroup;
  final dynamic territory;
  final dynamic currency;
  final dynamic totalQty;
  final dynamic baseTotal;
  final dynamic baseNetTotal;
  final dynamic grandTotal;
  final dynamic paymentTermsTemplate;
  final dynamic tcName;
  final dynamic terms;
  final dynamic secondaryCustomer;
  final dynamic taxCategory;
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
  final dynamic name;
  final dynamic creation;
  final dynamic modified;
  final dynamic modifiedBy;
  final dynamic itemCode;
  final dynamic itemName;
  final dynamic qty;
  final dynamic rate;
  final dynamic amount;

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
