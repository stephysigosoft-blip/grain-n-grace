class SecondaryCustomerModel {
  String? name;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? owner;
  int? docstatus;
  String? namingSeries;
  String? salutation;
  String? customerName;
  String? gender;
  String? customerType;
  String? defaultBankAccount;
  String? customerGroup;
  String? territory;
  String? taxId;
  String? taxCategory;
  int? soRequired;
  int? dnRequired;
  int? disabled;
  int? isInternalCustomer;
  String? defaultCurrency;
  String? defaultPriceList;
  String? customerPrimaryContact;
  String? mobileNo;
  String? emailId;
  String? primaryAddress;
  String? language;
  int? isFrozen;
  String? gstCategory;
  int? isSecondaryCustomer;
  String? endCustomer;

  SecondaryCustomerModel({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.namingSeries,
    this.salutation,
    this.customerName,
    this.gender,
    this.customerType,
    this.defaultBankAccount,
    this.customerGroup,
    this.territory,
    this.taxId,
    this.taxCategory,
    this.soRequired,
    this.dnRequired,
    this.disabled,
    this.isInternalCustomer,
    this.defaultCurrency,
    this.defaultPriceList,
    this.customerPrimaryContact,
    this.mobileNo,
    this.emailId,
    this.primaryAddress,
    this.language,
    this.isFrozen,
    this.gstCategory,
    this.isSecondaryCustomer,
    this.endCustomer
  });

  // Factory method to create a model from JSON
  factory SecondaryCustomerModel.fromJson(Map<String, dynamic> json) {
    return SecondaryCustomerModel(
      name: json['name'],
      creation: json['creation'],
      modified: json['modified'],
      modifiedBy: json['modified_by'],
      owner: json['owner'],
      docstatus: json['docstatus'],
      namingSeries: json['naming_series'],
      salutation: json['salutation'],
      customerName: json['customer_name'],
      gender: json['gender'],
      customerType: json['customer_type'],
      defaultBankAccount: json['default_bank_account'],
      customerGroup: json['customer_group'],
      territory: json['territory'],
      taxId: json['tax_id'],
      taxCategory: json['tax_category'],
      soRequired: json['so_required'],
      dnRequired: json['dn_required'],
      disabled: json['disabled'],
      isInternalCustomer: json['is_internal_customer'],
      defaultCurrency: json['default_currency'],
      defaultPriceList: json['default_price_list'],
      customerPrimaryContact: json['customer_primary_contact'],
      mobileNo: json['mobile_no'],
      emailId: json['email_id'],
      primaryAddress: json['primary_address'],
      language: json['language'],
      isFrozen: json['is_frozen'],
      gstCategory: json['gst_category'],
      isSecondaryCustomer: json['is_secondary_customer'],
      endCustomer: json['end_customer']
    );
  }
}
