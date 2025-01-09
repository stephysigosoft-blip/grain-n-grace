class ViewThirdCustomerModel {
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
  String? pan;
  String? taxWithholdingCategory;
  String? defaultBankAccount;
  String? leadName;
  String? image;
  String? accountManager;
  String? customerGroup;
  String? territory;
  String? taxId;
  String? taxCategory;
  int? soRequired;
  int? dnRequired;
  int? disabled;
  int? isInternalCustomer;
  String? representsCompany;
  String? defaultCurrency;
  String? defaultPriceList;
  String? website;
  String? customerPrimaryContact;
  String? mobileNo;
  String? emailId;
  String? customerPrimaryAddress;
  String? primaryAddress;
  String? paymentTerms;
  String? customerDetails;
  String? marketSegment;
  String? industry;
  String? language;
  int? isFrozen;
  String? loyaltyProgram;
  String? loyaltyProgramTier;
  String? defaultSalesPartner;
  double? defaultCommissionRate;
  String? customerPosId;
  String? gstCategory;
  String? exportType;
  String? oldCustomerId;
  String? opportunityName;
  String? gstin;
  int? isThirdCustomer;
  dynamic primaryCustomer;
  dynamic secondaryCustomer;
  dynamic route;

  ViewThirdCustomerModel({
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
    this.pan,
    this.taxWithholdingCategory,
    this.defaultBankAccount,
    this.leadName,
    this.image,
    this.accountManager,
    this.customerGroup,
    this.territory,
    this.taxId,
    this.taxCategory,
    this.soRequired,
    this.dnRequired,
    this.disabled,
    this.isInternalCustomer,
    this.representsCompany,
    this.defaultCurrency,
    this.defaultPriceList,
    this.website,
    this.customerPrimaryContact,
    this.mobileNo,
    this.emailId,
    this.customerPrimaryAddress,
    this.primaryAddress,
    this.paymentTerms,
    this.customerDetails,
    this.marketSegment,
    this.industry,
    this.language,
    this.isFrozen,
    this.loyaltyProgram,
    this.loyaltyProgramTier,
    this.defaultSalesPartner,
    this.defaultCommissionRate,
    this.customerPosId,
    this.gstCategory,
    this.exportType,
    this.oldCustomerId,
    this.opportunityName,
    this.gstin,
    this.isThirdCustomer,
    this.primaryCustomer,
    this.secondaryCustomer,
    this.route
  });

  factory ViewThirdCustomerModel.fromJson(Map<String, dynamic> json) {
    return ViewThirdCustomerModel(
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
      pan: json['pan'],
      taxWithholdingCategory: json['tax_withholding_category'],
      defaultBankAccount: json['default_bank_account'],
      leadName: json['lead_name'],
      image: json['image'],
      accountManager: json['account_manager'],
      customerGroup: json['customer_group'],
      territory: json['territory'],
      taxId: json['tax_id'],
      taxCategory: json['tax_category'],
      soRequired: json['so_required'],
      dnRequired: json['dn_required'],
      disabled: json['disabled'],
      isInternalCustomer: json['is_internal_customer'],
      representsCompany: json['represents_company'],
      defaultCurrency: json['default_currency'],
      defaultPriceList: json['default_price_list'],
      website: json['website'],
      customerPrimaryContact: json['customer_primary_contact'],
      mobileNo: json['mobile_no'],
      emailId: json['email_id'],
      customerPrimaryAddress: json['customer_primary_address'],
      primaryAddress: json['primary_address'],
      paymentTerms: json['payment_terms'],
      customerDetails: json['customer_details'],
      marketSegment: json['market_segment'],
      industry: json['industry'],
      language: json['language'],
      isFrozen: json['is_frozen'],
      loyaltyProgram: json['loyalty_program'],
      loyaltyProgramTier: json['loyalty_program_tier'],
      defaultSalesPartner: json['default_sales_partner'],
      defaultCommissionRate: (json['default_commission_rate'] != null)
          ? json['default_commission_rate'].toDouble()
          : 0.0,
      customerPosId: json['customer_pos_id'],
      gstCategory: json['gst_category'],
      exportType: json['export_type'],
      oldCustomerId: json['old_customer_id'],
      opportunityName: json['opportunity_name'],
      gstin: json['gstin'],
      isThirdCustomer: json['is_third_customer'],
      primaryCustomer: json['primary_customer'],
      secondaryCustomer: json['secondary_customer'],
        route: json['route']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'creation': creation,
      'modified': modified,
      'modified_by': modifiedBy,
      'owner': owner,
      'docstatus': docstatus,
      'naming_series': namingSeries,
      'salutation': salutation,
      'customer_name': customerName,
      'gender': gender,
      'customer_type': customerType,
      'pan': pan,
      'tax_withholding_category': taxWithholdingCategory,
      'default_bank_account': defaultBankAccount,
      'lead_name': leadName,
      'image': image,
      'account_manager': accountManager,
      'customer_group': customerGroup,
      'territory': territory,
      'tax_id': taxId,
      'tax_category': taxCategory,
      'so_required': soRequired,
      'dn_required': dnRequired,
      'disabled': disabled,
      'is_internal_customer': isInternalCustomer,
      'represents_company': representsCompany,
      'default_currency': defaultCurrency,
      'default_price_list': defaultPriceList,
      'website': website,
      'customer_primary_contact': customerPrimaryContact,
      'mobile_no': mobileNo,
      'email_id': emailId,
      'customer_primary_address': customerPrimaryAddress,
      'primary_address': primaryAddress,
      'payment_terms': paymentTerms,
      'customer_details': customerDetails,
      'market_segment': marketSegment,
      'industry': industry,
      'language': language,
      'is_frozen': isFrozen,
      'loyalty_program': loyaltyProgram,
      'loyalty_program_tier': loyaltyProgramTier,
      'default_sales_partner': defaultSalesPartner,
      'default_commission_rate': defaultCommissionRate,
      'customer_pos_id': customerPosId,
      'gst_category': gstCategory,
      'export_type': exportType,
      'old_customer_id': oldCustomerId,
      'opportunity_name': opportunityName,
      'gstin': gstin,
      'is_third_customer': isThirdCustomer,
      'primary_customer':primaryCustomer,
      'secondary_customer':secondaryCustomer,
      'route':route
    };
  }
}
