// To parse this JSON data, do
//
//     final newSalesOrder = newSalesOrderFromJson(jsonString);

import 'dart:convert';

NewSalesOrder newSalesOrderFromJson(String str) =>
    NewSalesOrder.fromJson(json.decode(str));

String newSalesOrderToJson(NewSalesOrder data) => json.encode(data.toJson());

class NewSalesOrder {
  Data data;

  NewSalesOrder({
    required this.data,
  });

  factory NewSalesOrder.fromJson(Map<String, dynamic> json) => NewSalesOrder(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  String name;
  String owner;
  DateTime creation;
  DateTime modified;
  String modifiedBy;
  dynamic parent;
  dynamic parentfield;
  dynamic parenttype;
  int idx;
  int docstatus;
  String title;
  String namingSeries;
  int secondarySalesOrder;
  String customer;
  String customerName;
  dynamic secondaryCustomer;
  String orderType;
  int skipDeliveryNote;
  dynamic amendedFrom;
  String company;
  DateTime transactionDate;
  DateTime deliveryDate;
  dynamic poNo;
  dynamic poDate;
  dynamic taxId;
  String costCenter;
  dynamic salesPerson;
  dynamic project;
  dynamic customerAddress;
  dynamic billingAddressGstin;
  dynamic addressDisplay;
  String contactPerson;
  String contactDisplay;
  dynamic contactPhone;
  dynamic contactMobile;
  String contactEmail;
  String companyAddress;
  String companyGstin;
  String companyAddressDisplay;
  String shippingAddressName;
  dynamic customerGstin;
  dynamic placeOfSupply;
  dynamic shippingAddress;
  dynamic dispatchAddressName;
  dynamic dispatchAddress;
  String customerGroup;
  String territory;
  String currency;
  double conversionRate;
  String sellingPriceList;
  String priceListCurrency;
  int plcConversionRate;
  int ignorePricingRule;
  String setWarehouse;
  dynamic scanBarcode;
  int totalQty;
  double baseTotal;
  double baseNetTotal;
  int totalNetWeight;
  double total;
  double netTotal;
  String taxCategory;
  dynamic shippingRule;
  dynamic taxesAndCharges;
  dynamic otherChargesCalculation;
  int baseTotalTaxesAndCharges;
  int totalTaxesAndCharges;
  int loyaltyPoints;
  int loyaltyAmount;
  dynamic couponCode;
  String applyDiscountOn;
  int baseDiscountAmount;
  int additionalDiscountPercentage;
  int discountAmount;
  double baseGrandTotal;
  int baseRoundingAdjustment;
  double baseRoundedTotal;
  String baseInWords;
  double grandTotal;
  int roundingAdjustment;
  double roundedTotal;
  String inWords;
  int advancePaid;
  int disableRoundedTotal;
  String paymentTermsTemplate;
  String tcName;
  dynamic terms;
  int isInternalCustomer;
  dynamic representsCompany;
  dynamic interCompanyOrderReference;
  dynamic partyAccountCurrency;
  dynamic source;
  dynamic campaign;
  String language;
  dynamic letterHead;
  String selectPrintHeading;
  int groupSameItems;
  String status;
  String deliveryStatus;
  int perDelivered;
  int perBilled;
  int perPicked;
  String billingStatus;
  dynamic salesPartner;
  double amountEligibleForCommission;
  int commissionRate;
  int totalCommission;
  dynamic fromDate;
  dynamic toDate;
  dynamic autoRepeat;
  String doctype;
  List<Item> items;
  List<dynamic> packedItems;
  List<dynamic> pricingRules;
  List<dynamic> taxes;
  List<PaymentSchedule> paymentSchedule;
  List<dynamic> salesTeam;

  Data({
    required this.name,
    required this.owner,
    required this.creation,
    required this.modified,
    required this.modifiedBy,
    this.parent,
    this.parentfield,
    this.parenttype,
    required this.idx,
    required this.docstatus,
    required this.title,
    required this.namingSeries,
    required this.secondarySalesOrder,
    required this.customer,
    required this.customerName,
    this.secondaryCustomer,
    required this.orderType,
    required this.skipDeliveryNote,
    this.amendedFrom,
    required this.company,
    required this.transactionDate,
    required this.deliveryDate,
    this.poNo,
    this.poDate,
    this.taxId,
    required this.costCenter,
    this.salesPerson,
    this.project,
    this.customerAddress,
    this.billingAddressGstin,
    this.addressDisplay,
    required this.contactPerson,
    required this.contactDisplay,
    this.contactPhone,
    this.contactMobile,
    required this.contactEmail,
    required this.companyAddress,
    required this.companyGstin,
    required this.companyAddressDisplay,
    required this.shippingAddressName,
    this.customerGstin,
    this.placeOfSupply,
    this.shippingAddress,
    this.dispatchAddressName,
    this.dispatchAddress,
    required this.customerGroup,
    required this.territory,
    required this.currency,
    required this.conversionRate,
    required this.sellingPriceList,
    required this.priceListCurrency,
    required this.plcConversionRate,
    required this.ignorePricingRule,
    required this.setWarehouse,
    this.scanBarcode,
    required this.totalQty,
    required this.baseTotal,
    required this.baseNetTotal,
    required this.totalNetWeight,
    required this.total,
    required this.netTotal,
    required this.taxCategory,
    this.shippingRule,
    this.taxesAndCharges,
    this.otherChargesCalculation,
    required this.baseTotalTaxesAndCharges,
    required this.totalTaxesAndCharges,
    required this.loyaltyPoints,
    required this.loyaltyAmount,
    this.couponCode,
    required this.applyDiscountOn,
    required this.baseDiscountAmount,
    required this.additionalDiscountPercentage,
    required this.discountAmount,
    required this.baseGrandTotal,
    required this.baseRoundingAdjustment,
    required this.baseRoundedTotal,
    required this.baseInWords,
    required this.grandTotal,
    required this.roundingAdjustment,
    required this.roundedTotal,
    required this.inWords,
    required this.advancePaid,
    required this.disableRoundedTotal,
    required this.paymentTermsTemplate,
    required this.tcName,
    this.terms,
    required this.isInternalCustomer,
    this.representsCompany,
    this.interCompanyOrderReference,
    this.partyAccountCurrency,
    this.source,
    this.campaign,
    required this.language,
    this.letterHead,
    required this.selectPrintHeading,
    required this.groupSameItems,
    required this.status,
    required this.deliveryStatus,
    required this.perDelivered,
    required this.perBilled,
    required this.perPicked,
    required this.billingStatus,
    this.salesPartner,
    required this.amountEligibleForCommission,
    required this.commissionRate,
    required this.totalCommission,
    this.fromDate,
    this.toDate,
    this.autoRepeat,
    required this.doctype,
    required this.items,
    required this.packedItems,
    required this.pricingRules,
    required this.taxes,
    required this.paymentSchedule,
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
        title: json["title"],
        namingSeries: json["naming_series"],
        secondarySalesOrder: json["secondary_sales_order"],
        customer: json["customer"],
        customerName: json["customer_name"],
        secondaryCustomer: json["secondary_customer"],
        orderType: json["order_type"],
        skipDeliveryNote: json["skip_delivery_note"],
        amendedFrom: json["amended_from"],
        company: json["company"],
        transactionDate: DateTime.parse(json["transaction_date"]),
        deliveryDate: DateTime.parse(json["delivery_date"]),
        poNo: json["po_no"],
        poDate: json["po_date"],
        taxId: json["tax_id"],
        costCenter: json["cost_center"],
        salesPerson: json["sales_person"],
        project: json["project"],
        customerAddress: json["customer_address"],
        billingAddressGstin: json["billing_address_gstin"],
        addressDisplay: json["address_display"],
        contactPerson: json["contact_person"],
        contactDisplay: json["contact_display"],
        contactPhone: json["contact_phone"],
        contactMobile: json["contact_mobile"],
        contactEmail: json["contact_email"],
        companyAddress: json["company_address"],
        companyGstin: json["company_gstin"],
        companyAddressDisplay: json["company_address_display"],
        shippingAddressName: json["shipping_address_name"],
        customerGstin: json["customer_gstin"],
        placeOfSupply: json["place_of_supply"],
        shippingAddress: json["shipping_address"],
        dispatchAddressName: json["dispatch_address_name"],
        dispatchAddress: json["dispatch_address"],
        customerGroup: json["customer_group"],
        territory: json["territory"],
        currency: json["currency"],
        conversionRate: json["conversion_rate"]?.toDouble(),
        sellingPriceList: json["selling_price_list"],
        priceListCurrency: json["price_list_currency"],
        plcConversionRate: json["plc_conversion_rate"],
        ignorePricingRule: json["ignore_pricing_rule"],
        setWarehouse: json["set_warehouse"],
        scanBarcode: json["scan_barcode"],
        totalQty: json["total_qty"],
        baseTotal: json["base_total"]?.toDouble(),
        baseNetTotal: json["base_net_total"]?.toDouble(),
        totalNetWeight: json["total_net_weight"],
        total: json["total"]?.toDouble(),
        netTotal: json["net_total"]?.toDouble(),
        taxCategory: json["tax_category"],
        shippingRule: json["shipping_rule"],
        taxesAndCharges: json["taxes_and_charges"],
        otherChargesCalculation: json["other_charges_calculation"],
        baseTotalTaxesAndCharges: json["base_total_taxes_and_charges"],
        totalTaxesAndCharges: json["total_taxes_and_charges"],
        loyaltyPoints: json["loyalty_points"],
        loyaltyAmount: json["loyalty_amount"],
        couponCode: json["coupon_code"],
        applyDiscountOn: json["apply_discount_on"],
        baseDiscountAmount: json["base_discount_amount"],
        additionalDiscountPercentage: json["additional_discount_percentage"],
        discountAmount: json["discount_amount"],
        baseGrandTotal: json["base_grand_total"]?.toDouble(),
        baseRoundingAdjustment: json["base_rounding_adjustment"],
        baseRoundedTotal: json["base_rounded_total"]?.toDouble(),
        baseInWords: json["base_in_words"],
        grandTotal: json["grand_total"]?.toDouble(),
        roundingAdjustment: json["rounding_adjustment"],
        roundedTotal: json["rounded_total"]?.toDouble(),
        inWords: json["in_words"],
        advancePaid: json["advance_paid"],
        disableRoundedTotal: json["disable_rounded_total"],
        paymentTermsTemplate: json["payment_terms_template"],
        tcName: json["tc_name"],
        terms: json["terms"],
        isInternalCustomer: json["is_internal_customer"],
        representsCompany: json["represents_company"],
        interCompanyOrderReference: json["inter_company_order_reference"],
        partyAccountCurrency: json["party_account_currency"],
        source: json["source"],
        campaign: json["campaign"],
        language: json["language"],
        letterHead: json["letter_head"],
        selectPrintHeading: json["select_print_heading"],
        groupSameItems: json["group_same_items"],
        status: json["status"],
        deliveryStatus: json["delivery_status"],
        perDelivered: json["per_delivered"],
        perBilled: json["per_billed"],
        perPicked: json["per_picked"],
        billingStatus: json["billing_status"],
        salesPartner: json["sales_partner"],
        amountEligibleForCommission:
            json["amount_eligible_for_commission"]?.toDouble(),
        commissionRate: json["commission_rate"],
        totalCommission: json["total_commission"],
        fromDate: json["from_date"],
        toDate: json["to_date"],
        autoRepeat: json["auto_repeat"],
        doctype: json["doctype"],
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
        packedItems: List<dynamic>.from(json["packed_items"].map((x) => x)),
        pricingRules: List<dynamic>.from(json["pricing_rules"].map((x) => x)),
        taxes: List<dynamic>.from(json["taxes"].map((x) => x)),
        paymentSchedule: List<PaymentSchedule>.from(
            json["payment_schedule"].map((x) => PaymentSchedule.fromJson(x))),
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
        "title": title,
        "naming_series": namingSeries,
        "secondary_sales_order": secondarySalesOrder,
        "customer": customer,
        "customer_name": customerName,
        "secondary_customer": secondaryCustomer,
        "order_type": orderType,
        "skip_delivery_note": skipDeliveryNote,
        "amended_from": amendedFrom,
        "company": company,
        "transaction_date":
            "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
        "delivery_date":
            "${deliveryDate.year.toString().padLeft(4, '0')}-${deliveryDate.month.toString().padLeft(2, '0')}-${deliveryDate.day.toString().padLeft(2, '0')}",
        "po_no": poNo,
        "po_date": poDate,
        "tax_id": taxId,
        "cost_center": costCenter,
        "sales_person": salesPerson,
        "project": project,
        "customer_address": customerAddress,
        "billing_address_gstin": billingAddressGstin,
        "address_display": addressDisplay,
        "contact_person": contactPerson,
        "contact_display": contactDisplay,
        "contact_phone": contactPhone,
        "contact_mobile": contactMobile,
        "contact_email": contactEmail,
        "company_address": companyAddress,
        "company_gstin": companyGstin,
        "company_address_display": companyAddressDisplay,
        "shipping_address_name": shippingAddressName,
        "customer_gstin": customerGstin,
        "place_of_supply": placeOfSupply,
        "shipping_address": shippingAddress,
        "dispatch_address_name": dispatchAddressName,
        "dispatch_address": dispatchAddress,
        "customer_group": customerGroup,
        "territory": territory,
        "currency": currency,
        "conversion_rate": conversionRate,
        "selling_price_list": sellingPriceList,
        "price_list_currency": priceListCurrency,
        "plc_conversion_rate": plcConversionRate,
        "ignore_pricing_rule": ignorePricingRule,
        "set_warehouse": setWarehouse,
        "scan_barcode": scanBarcode,
        "total_qty": totalQty,
        "base_total": baseTotal,
        "base_net_total": baseNetTotal,
        "total_net_weight": totalNetWeight,
        "total": total,
        "net_total": netTotal,
        "tax_category": taxCategory,
        "shipping_rule": shippingRule,
        "taxes_and_charges": taxesAndCharges,
        "other_charges_calculation": otherChargesCalculation,
        "base_total_taxes_and_charges": baseTotalTaxesAndCharges,
        "total_taxes_and_charges": totalTaxesAndCharges,
        "loyalty_points": loyaltyPoints,
        "loyalty_amount": loyaltyAmount,
        "coupon_code": couponCode,
        "apply_discount_on": applyDiscountOn,
        "base_discount_amount": baseDiscountAmount,
        "additional_discount_percentage": additionalDiscountPercentage,
        "discount_amount": discountAmount,
        "base_grand_total": baseGrandTotal,
        "base_rounding_adjustment": baseRoundingAdjustment,
        "base_rounded_total": baseRoundedTotal,
        "base_in_words": baseInWords,
        "grand_total": grandTotal,
        "rounding_adjustment": roundingAdjustment,
        "rounded_total": roundedTotal,
        "in_words": inWords,
        "advance_paid": advancePaid,
        "disable_rounded_total": disableRoundedTotal,
        "payment_terms_template": paymentTermsTemplate,
        "tc_name": tcName,
        "terms": terms,
        "is_internal_customer": isInternalCustomer,
        "represents_company": representsCompany,
        "inter_company_order_reference": interCompanyOrderReference,
        "party_account_currency": partyAccountCurrency,
        "source": source,
        "campaign": campaign,
        "language": language,
        "letter_head": letterHead,
        "select_print_heading": selectPrintHeading,
        "group_same_items": groupSameItems,
        "status": status,
        "delivery_status": deliveryStatus,
        "per_delivered": perDelivered,
        "per_billed": perBilled,
        "per_picked": perPicked,
        "billing_status": billingStatus,
        "sales_partner": salesPartner,
        "amount_eligible_for_commission": amountEligibleForCommission,
        "commission_rate": commissionRate,
        "total_commission": totalCommission,
        "from_date": fromDate,
        "to_date": toDate,
        "auto_repeat": autoRepeat,
        "doctype": doctype,
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
        "packed_items": List<dynamic>.from(packedItems.map((x) => x)),
        "pricing_rules": List<dynamic>.from(pricingRules.map((x) => x)),
        "taxes": List<dynamic>.from(taxes.map((x) => x)),
        "payment_schedule":
            List<dynamic>.from(paymentSchedule.map((x) => x.toJson())),
        "sales_team": List<dynamic>.from(salesTeam.map((x) => x)),
      };
}

class Item {
  String name;
  String owner;
  DateTime creation;
  DateTime modified;
  String modifiedBy;
  String parent;
  String parentfield;
  String parenttype;
  int idx;
  int docstatus;
  String itemCode;
  dynamic customerItemCode;
  int ensureDeliveryBasedOnProducedSerialNo;
  DateTime deliveryDate;
  String itemName;
  String description;
  String gstHsnCode;
  int isNilExempt;
  int isNonGst;
  String itemGroup;
  String brand;
  String image;
  int qty;
  String stockUom;
  int pickedQty;
  String uom;
  int conversionFactor;
  int stockQty;
  double priceListRate;
  double basePriceListRate;
  String marginType;
  int marginRateOrAmount;
  int rateWithMargin;
  int discountPercentage;
  int discountAmount;
  int baseRateWithMargin;
  double rate;
  double amount;
  dynamic itemTaxTemplate;
  double baseRate;
  double baseAmount;
  dynamic pricingRules;
  double stockUomRate;
  int isFreeItem;
  int grantCommission;
  double netRate;
  double netAmount;
  double baseNetRate;
  double baseNetAmount;
  int billedAmt;
  int valuationRate;
  double grossProfit;
  int deliveredBySupplier;
  dynamic supplier;
  int weightPerUnit;
  int totalWeight;
  String weightUom;
  String warehouse;
  dynamic targetWarehouse;
  dynamic prevdocDocname;
  int againstBlanketOrder;
  dynamic blanketOrder;
  int blanketOrderRate;
  String bomNo;
  int projectedQty;
  int actualQty;
  int orderedQty;
  int plannedQty;
  int workOrderQty;
  int producedQty;
  int deliveredQty;
  int returnedQty;
  dynamic additionalNotes;
  int pageBreak;
  String itemTaxRate;
  DateTime transactionDate;
  String doctype;
  int unsaved;

  Item({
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
    required this.itemCode,
    this.customerItemCode,
    required this.ensureDeliveryBasedOnProducedSerialNo,
    required this.deliveryDate,
    required this.itemName,
    required this.description,
    required this.gstHsnCode,
    required this.isNilExempt,
    required this.isNonGst,
    required this.itemGroup,
    required this.brand,
    required this.image,
    required this.qty,
    required this.stockUom,
    required this.pickedQty,
    required this.uom,
    required this.conversionFactor,
    required this.stockQty,
    required this.priceListRate,
    required this.basePriceListRate,
    required this.marginType,
    required this.marginRateOrAmount,
    required this.rateWithMargin,
    required this.discountPercentage,
    required this.discountAmount,
    required this.baseRateWithMargin,
    required this.rate,
    required this.amount,
    this.itemTaxTemplate,
    required this.baseRate,
    required this.baseAmount,
    this.pricingRules,
    required this.stockUomRate,
    required this.isFreeItem,
    required this.grantCommission,
    required this.netRate,
    required this.netAmount,
    required this.baseNetRate,
    required this.baseNetAmount,
    required this.billedAmt,
    required this.valuationRate,
    required this.grossProfit,
    required this.deliveredBySupplier,
    this.supplier,
    required this.weightPerUnit,
    required this.totalWeight,
    required this.weightUom,
    required this.warehouse,
    this.targetWarehouse,
    this.prevdocDocname,
    required this.againstBlanketOrder,
    this.blanketOrder,
    required this.blanketOrderRate,
    required this.bomNo,
    required this.projectedQty,
    required this.actualQty,
    required this.orderedQty,
    required this.plannedQty,
    required this.workOrderQty,
    required this.producedQty,
    required this.deliveredQty,
    required this.returnedQty,
    this.additionalNotes,
    required this.pageBreak,
    required this.itemTaxRate,
    required this.transactionDate,
    required this.doctype,
    required this.unsaved,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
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
        itemCode: json["item_code"],
        customerItemCode: json["customer_item_code"],
        ensureDeliveryBasedOnProducedSerialNo:
            json["ensure_delivery_based_on_produced_serial_no"],
        deliveryDate: DateTime.parse(json["delivery_date"]),
        itemName: json["item_name"],
        description: json["description"],
        gstHsnCode: json["gst_hsn_code"],
        isNilExempt: json["is_nil_exempt"],
        isNonGst: json["is_non_gst"],
        itemGroup: json["item_group"],
        brand: json["brand"],
        image: json["image"],
        qty: json["qty"],
        stockUom: json["stock_uom"],
        pickedQty: json["picked_qty"],
        uom: json["uom"],
        conversionFactor: json["conversion_factor"],
        stockQty: json["stock_qty"],
        priceListRate: json["price_list_rate"]?.toDouble(),
        basePriceListRate: json["base_price_list_rate"]?.toDouble(),
        marginType: json["margin_type"],
        marginRateOrAmount: json["margin_rate_or_amount"],
        rateWithMargin: json["rate_with_margin"],
        discountPercentage: json["discount_percentage"],
        discountAmount: json["discount_amount"],
        baseRateWithMargin: json["base_rate_with_margin"],
        rate: json["rate"]?.toDouble(),
        amount: json["amount"]?.toDouble(),
        itemTaxTemplate: json["item_tax_template"],
        baseRate: json["base_rate"]?.toDouble(),
        baseAmount: json["base_amount"]?.toDouble(),
        pricingRules: json["pricing_rules"],
        stockUomRate: json["stock_uom_rate"]?.toDouble(),
        isFreeItem: json["is_free_item"],
        grantCommission: json["grant_commission"],
        netRate: json["net_rate"]?.toDouble(),
        netAmount: json["net_amount"]?.toDouble(),
        baseNetRate: json["base_net_rate"]?.toDouble(),
        baseNetAmount: json["base_net_amount"]?.toDouble(),
        billedAmt: json["billed_amt"],
        valuationRate: json["valuation_rate"],
        grossProfit: json["gross_profit"]?.toDouble(),
        deliveredBySupplier: json["delivered_by_supplier"],
        supplier: json["supplier"],
        weightPerUnit: json["weight_per_unit"],
        totalWeight: json["total_weight"],
        weightUom: json["weight_uom"],
        warehouse: json["warehouse"],
        targetWarehouse: json["target_warehouse"],
        prevdocDocname: json["prevdoc_docname"],
        againstBlanketOrder: json["against_blanket_order"],
        blanketOrder: json["blanket_order"],
        blanketOrderRate: json["blanket_order_rate"],
        bomNo: json["bom_no"],
        projectedQty: json["projected_qty"],
        actualQty: json["actual_qty"],
        orderedQty: json["ordered_qty"],
        plannedQty: json["planned_qty"],
        workOrderQty: json["work_order_qty"],
        producedQty: json["produced_qty"],
        deliveredQty: json["delivered_qty"],
        returnedQty: json["returned_qty"],
        additionalNotes: json["additional_notes"],
        pageBreak: json["page_break"],
        itemTaxRate: json["item_tax_rate"],
        transactionDate: DateTime.parse(json["transaction_date"]),
        doctype: json["doctype"],
        unsaved: json["__unsaved"],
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
        "item_code": itemCode,
        "customer_item_code": customerItemCode,
        "ensure_delivery_based_on_produced_serial_no":
            ensureDeliveryBasedOnProducedSerialNo,
        "delivery_date":
            "${deliveryDate.year.toString().padLeft(4, '0')}-${deliveryDate.month.toString().padLeft(2, '0')}-${deliveryDate.day.toString().padLeft(2, '0')}",
        "item_name": itemName,
        "description": description,
        "gst_hsn_code": gstHsnCode,
        "is_nil_exempt": isNilExempt,
        "is_non_gst": isNonGst,
        "item_group": itemGroup,
        "brand": brand,
        "image": image,
        "qty": qty,
        "stock_uom": stockUom,
        "picked_qty": pickedQty,
        "uom": uom,
        "conversion_factor": conversionFactor,
        "stock_qty": stockQty,
        "price_list_rate": priceListRate,
        "base_price_list_rate": basePriceListRate,
        "margin_type": marginType,
        "margin_rate_or_amount": marginRateOrAmount,
        "rate_with_margin": rateWithMargin,
        "discount_percentage": discountPercentage,
        "discount_amount": discountAmount,
        "base_rate_with_margin": baseRateWithMargin,
        "rate": rate,
        "amount": amount,
        "item_tax_template": itemTaxTemplate,
        "base_rate": baseRate,
        "base_amount": baseAmount,
        "pricing_rules": pricingRules,
        "stock_uom_rate": stockUomRate,
        "is_free_item": isFreeItem,
        "grant_commission": grantCommission,
        "net_rate": netRate,
        "net_amount": netAmount,
        "base_net_rate": baseNetRate,
        "base_net_amount": baseNetAmount,
        "billed_amt": billedAmt,
        "valuation_rate": valuationRate,
        "gross_profit": grossProfit,
        "delivered_by_supplier": deliveredBySupplier,
        "supplier": supplier,
        "weight_per_unit": weightPerUnit,
        "total_weight": totalWeight,
        "weight_uom": weightUom,
        "warehouse": warehouse,
        "target_warehouse": targetWarehouse,
        "prevdoc_docname": prevdocDocname,
        "against_blanket_order": againstBlanketOrder,
        "blanket_order": blanketOrder,
        "blanket_order_rate": blanketOrderRate,
        "bom_no": bomNo,
        "projected_qty": projectedQty,
        "actual_qty": actualQty,
        "ordered_qty": orderedQty,
        "planned_qty": plannedQty,
        "work_order_qty": workOrderQty,
        "produced_qty": producedQty,
        "delivered_qty": deliveredQty,
        "returned_qty": returnedQty,
        "additional_notes": additionalNotes,
        "page_break": pageBreak,
        "item_tax_rate": itemTaxRate,
        "transaction_date":
            "${transactionDate.year.toString().padLeft(4, '0')}-${transactionDate.month.toString().padLeft(2, '0')}-${transactionDate.day.toString().padLeft(2, '0')}",
        "doctype": doctype,
        "__unsaved": unsaved,
      };
}

class PaymentSchedule {
  String name;
  dynamic owner;
  DateTime creation;
  DateTime modified;
  String modifiedBy;
  String parent;
  String parentfield;
  String parenttype;
  int idx;
  int docstatus;
  String paymentTerm;
  String description;
  DateTime dueDate;
  String modeOfPayment;
  int invoicePortion;
  String discountType;
  DateTime discountDate;
  int discount;
  double paymentAmount;
  double outstanding;
  int paidAmount;
  int discountedAmount;
  double basePaymentAmount;
  String doctype;

  PaymentSchedule({
    required this.name,
    this.owner,
    required this.creation,
    required this.modified,
    required this.modifiedBy,
    required this.parent,
    required this.parentfield,
    required this.parenttype,
    required this.idx,
    required this.docstatus,
    required this.paymentTerm,
    required this.description,
    required this.dueDate,
    required this.modeOfPayment,
    required this.invoicePortion,
    required this.discountType,
    required this.discountDate,
    required this.discount,
    required this.paymentAmount,
    required this.outstanding,
    required this.paidAmount,
    required this.discountedAmount,
    required this.basePaymentAmount,
    required this.doctype,
  });

  factory PaymentSchedule.fromJson(Map<String, dynamic> json) =>
      PaymentSchedule(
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
        paymentTerm: json["payment_term"],
        description: json["description"],
        dueDate: DateTime.parse(json["due_date"]),
        modeOfPayment: json["mode_of_payment"],
        invoicePortion: json["invoice_portion"],
        discountType: json["discount_type"],
        discountDate: DateTime.parse(json["discount_date"]),
        discount: json["discount"],
        paymentAmount: json["payment_amount"]?.toDouble(),
        outstanding: json["outstanding"]?.toDouble(),
        paidAmount: json["paid_amount"],
        discountedAmount: json["discounted_amount"],
        basePaymentAmount: json["base_payment_amount"]?.toDouble(),
        doctype: json["doctype"],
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
        "payment_term": paymentTerm,
        "description": description,
        "due_date":
            "${dueDate.year.toString().padLeft(4, '0')}-${dueDate.month.toString().padLeft(2, '0')}-${dueDate.day.toString().padLeft(2, '0')}",
        "mode_of_payment": modeOfPayment,
        "invoice_portion": invoicePortion,
        "discount_type": discountType,
        "discount_date":
            "${discountDate.year.toString().padLeft(4, '0')}-${discountDate.month.toString().padLeft(2, '0')}-${discountDate.day.toString().padLeft(2, '0')}",
        "discount": discount,
        "payment_amount": paymentAmount,
        "outstanding": outstanding,
        "paid_amount": paidAmount,
        "discounted_amount": discountedAmount,
        "base_payment_amount": basePaymentAmount,
        "doctype": doctype,
      };
}
