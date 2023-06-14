// To parse this JSON data, do
//
//     final createPrimaryCustomerModel = createPrimaryCustomerModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

CreatePrimaryCustomerModel createPrimaryCustomerModelFromJson(String str) => CreatePrimaryCustomerModel.fromJson(json.decode(str));

String createPrimaryCustomerModelToJson(CreatePrimaryCustomerModel data) => json.encode(data.toJson());

class CreatePrimaryCustomerModel {
  Data data;

  CreatePrimaryCustomerModel({
    required this.data,
  });

  factory CreatePrimaryCustomerModel.fromJson(Map<String, dynamic> json) => CreatePrimaryCustomerModel(
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
  };
}

class Data {
  String name;
  dynamic owner;
  dynamic creation;
  dynamic modified;
  String modifiedBy;
  dynamic parent;
  dynamic parentfield;
  dynamic parenttype;
  dynamic idx;
  dynamic docstatus;
  dynamic oldCustomerId;
  dynamic namingSeries;
  dynamic salutation;
  dynamic customerName;
  dynamic gender;
  dynamic customerType;
  dynamic gstCategory;
  dynamic exportType;
  dynamic pan;
  dynamic taxWithholdingCategory;
  dynamic defaultBankAccount;
  dynamic leadName;
  dynamic opportunityName;
  dynamic image;
  dynamic accountManager;
  dynamic customerGroup;
  dynamic territory;
  dynamic route;
  dynamic uploadPhoto;
  dynamic taxId;
  dynamic taxCategory;
  dynamic soRequired;
  dynamic dnRequired;
  dynamic disabled;
  dynamic isInternalCustomer;
  dynamic representsCompany;
  dynamic defaultCurrency;
  dynamic defaultPriceList;
  dynamic website;
  dynamic customerPrimaryContact;
  dynamic mobileNo;
  dynamic emailId;
  dynamic customerPrimaryAddress;
  dynamic primaryAddress;
  dynamic paymentTerms;
  dynamic customerDetails;
  dynamic marketSegment;
  dynamic industry;
  dynamic language;
  dynamic sourceDepartment;
  dynamic isFrozen;
  dynamic loyaltyProgram;
  dynamic loyaltyProgramTier;
  dynamic defaultSalesPartner;
  dynamic defaultCommissionRate;
  dynamic customerPosId;
  dynamic doctype;
  List<dynamic> companies;
  List<dynamic> accounts;
  List<dynamic> creditLimits;
  List<dynamic> salesTeam;

  Data({
    required this.name,
    required this.owner,
    required this.creation,
    required this.modified,
    required this.modifiedBy,
    required this.parent,
    required this.parentfield,
    required this.parenttype,
    required this.idx,
    required this.docstatus,
    required this.oldCustomerId,
    required this.namingSeries,
    required this.salutation,
    required this.customerName,
    required this.gender,
    required this.customerType,
    required this.gstCategory,
    required this.exportType,
    required this.pan,
    required this.taxWithholdingCategory,
    required this.defaultBankAccount,
    required this.leadName,
    required this.opportunityName,
    required this.image,
    required this.accountManager,
    required this.customerGroup,
    required this.territory,
    required this.route,
    required this.uploadPhoto,
    required this.taxId,
    required this.taxCategory,
    required this.soRequired,
    required this.dnRequired,
    required this.disabled,
    required this.isInternalCustomer,
    required this.representsCompany,
    required this.defaultCurrency,
    required this.defaultPriceList,
    required this.website,
    required this.customerPrimaryContact,
    required this.mobileNo,
    required this.emailId,
    required this.customerPrimaryAddress,
    required this.primaryAddress,
    required this.paymentTerms,
    required this.customerDetails,
    required this.marketSegment,
    required this.industry,
    required this.language,
    required this.sourceDepartment,
    required this.isFrozen,
    required this.loyaltyProgram,
    required this.loyaltyProgramTier,
    required this.defaultSalesPartner,
    required this.defaultCommissionRate,
    required this.customerPosId,
    required this.doctype,
    required this.companies,
    required this.accounts,
    required this.creditLimits,
    required this.salesTeam,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    name: json["name"],
    owner: json["owner"],
    creation: DateTime.parse(json["creation"]),
    modified: DateTime.parse(json["modified"]),
    modifiedBy: json["modified_by"],
    parent: json["parent"],
    parentfield: json["parentfield"],
    parenttype: json["parenttype"],
    idx: json["idx"],
    docstatus: json["docstatus"],
    oldCustomerId: json["old_customer_id"],
    namingSeries: json["naming_series"],
    salutation: json["salutation"],
    customerName: json["customer_name"],
    gender: json["gender"],
    customerType: json["customer_type"],
    gstCategory: json["gst_category"],
    exportType: json["export_type"],
    pan: json["pan"],
    taxWithholdingCategory: json["tax_withholding_category"],
    defaultBankAccount: json["default_bank_account"],
    leadName: json["lead_name"],
    opportunityName: json["opportunity_name"],
    image: json["image"],
    accountManager: json["account_manager"],
    customerGroup: json["customer_group"],
    territory: json["territory"],
    route: json["route"],
    uploadPhoto: json["upload_photo"],
    taxId: json["tax_id"],
    taxCategory: json["tax_category"],
    soRequired: json["so_required"],
    dnRequired: json["dn_required"],
    disabled: json["disabled"],
    isInternalCustomer: json["is_internal_customer"],
    representsCompany: json["represents_company"],
    defaultCurrency: json["default_currency"],
    defaultPriceList: json["default_price_list"],
    website: json["website"],
    customerPrimaryContact: json["customer_primary_contact"],
    mobileNo: json["mobile_no"],
    emailId: json["email_id"],
    customerPrimaryAddress: json["customer_primary_address"],
    primaryAddress: json["primary_address"],
    paymentTerms: json["payment_terms"],
    customerDetails: json["customer_details"],
    marketSegment: json["market_segment"],
    industry: json["industry"],
    language: json["language"],
    sourceDepartment: json["source_department"],
    isFrozen: json["is_frozen"],
    loyaltyProgram: json["loyalty_program"],
    loyaltyProgramTier: json["loyalty_program_tier"],
    defaultSalesPartner: json["default_sales_partner"],
    defaultCommissionRate: json["default_commission_rate"],
    customerPosId: json["customer_pos_id"],
    doctype: json["doctype"],
    companies: List<dynamic>.from(json["companies"].map((x) => x)),
    accounts: List<dynamic>.from(json["accounts"].map((x) => x)),
    creditLimits: List<dynamic>.from(json["credit_limits"].map((x) => x)),
    salesTeam: List<dynamic>.from(json["sales_team"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "owner": owner,
    "creation": creation.toIso8601String(),
    "modified": modified.toIso8601String(),
    "modified_by": modifiedBy,
    "parent": parent,
    "parentfield": parentfield,
    "parenttype": parenttype,
    "idx": idx,
    "docstatus": docstatus,
    "old_customer_id": oldCustomerId,
    "naming_series": namingSeries,
    "salutation": salutation,
    "customer_name": customerName,
    "gender": gender,
    "customer_type": customerType,
    "gst_category": gstCategory,
    "export_type": exportType,
    "pan": pan,
    "tax_withholding_category": taxWithholdingCategory,
    "default_bank_account": defaultBankAccount,
    "lead_name": leadName,
    "opportunity_name": opportunityName,
    "image": image,
    "account_manager": accountManager,
    "customer_group": customerGroup,
    "territory": territory,
    "route": route,
    "upload_photo": uploadPhoto,
    "tax_id": taxId,
    "tax_category": taxCategory,
    "so_required": soRequired,
    "dn_required": dnRequired,
    "disabled": disabled,
    "is_internal_customer": isInternalCustomer,
    "represents_company": representsCompany,
    "default_currency": defaultCurrency,
    "default_price_list": defaultPriceList,
    "website": website,
    "customer_primary_contact": customerPrimaryContact,
    "mobile_no": mobileNo,
    "email_id": emailId,
    "customer_primary_address": customerPrimaryAddress,
    "primary_address": primaryAddress,
    "payment_terms": paymentTerms,
    "customer_details": customerDetails,
    "market_segment": marketSegment,
    "industry": industry,
    "language": language,
    "source_department": sourceDepartment,
    "is_frozen": isFrozen,
    "loyalty_program": loyaltyProgram,
    "loyalty_program_tier": loyaltyProgramTier,
    "default_sales_partner": defaultSalesPartner,
    "default_commission_rate": defaultCommissionRate,
    "customer_pos_id": customerPosId,
    "doctype": doctype,
    "companies": List<dynamic>.from(companies.map((x) => x)),
    "accounts": List<dynamic>.from(accounts.map((x) => x)),
    "credit_limits": List<dynamic>.from(creditLimits.map((x) => x)),
    "sales_team": List<dynamic>.from(salesTeam.map((x) => x)),
  };
}
