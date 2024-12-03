class ThirdSalesOrderModel {
  final String? name;
  final String? creation;
  final String? modified;
  final String? modifiedBy;
  final String? owner;
  final int? docstatus;
  final String? parent;
  final String? parentfield;
  final String? parenttype;
  final int? idx;
  final String? title;
  final String? namingSeries;
  final String? customer;
  final String? customerName;
  final String? orderType;
  final int? skipDeliveryNote;
  final String? amendedFrom;
  final String? company;
  final String? transactionDate;
  final String? deliveryDate;
  final String? poNo;
  final String? poDate;
  final String? taxId;
  final String? customerAddress;
  final String? addressDisplay;
  final String? contactPerson;
  final String? contactDisplay;
  final String? contactPhone;
  final String? contactMobile;
  final String? contactEmail;
  final String? companyAddress;
  final String? companyAddressDisplay;
  final String? shippingAddressName;
  final String? shippingAddress;
  final String? customerGroup;
  final String? territory;
  final String? currency;
  final double? conversionRate;
  final String? sellingPriceList;
  final String? priceListCurrency;
  final double? plcConversionRate;
  final int? ignorePricingRule;
  final String? setWarehouse;
  final String? scanBarcode;
  final double? totalQty;
  final double? baseTotal;
  final double? baseNetTotal;
  final double? totalNetWeight;
  final double? total;
  final double? netTotal;
  final String? taxCategory;
  final String? shippingRule;
  final String? taxesAndCharges;
  final String? otherChargesCalculation;
  final double? baseTotalTaxesAndCharges;
  final double? totalTaxesAndCharges;
  final int? loyaltyPoints;
  final double? loyaltyAmount;
  final String? couponCode;
  final String? applyDiscountOn;
  final double? baseDiscountAmount;
  final double? additionalDiscountPercentage;
  final double? discountAmount;
  final double? baseGrandTotal;
  final double? baseRoundingAdjustment;
  final double? baseRoundedTotal;
  final String? baseInWords;
  final double? grandTotal;
  final double? roundingAdjustment;
  final double? roundedTotal;
  final String? inWords;
  final double? advancePaid;
  final int? disableRoundedTotal;
  final String? paymentTermsTemplate;
  final String? tcName;
  final String? terms;
  final int? isInternalCustomer;
  final String? representsCompany;
  final String? interCompanyOrderReference;
  final String? project;
  final String? partyAccountCurrency;
  final String? source;
  final String? campaign;
  final String? language;
  final String? letterHead;
  final String? selectPrintHeading;
  final int? groupSameItems;
  final String? status;
  final String? deliveryStatus;
  final double? perDelivered;
  final double? perBilled;
  final String? billingStatus;
  final String? salesPartner;
  final double? commissionRate;
  final double? totalCommission;
  final String? fromDate;
  final String? toDate;
  final String? autoRepeat;
  final String? userTags;
  final String? comments;
  final String? assign;
  final String? likedBy;
  final String? seen;
  final String? billingAddressGstin;
  final String? customerGstin;
  final String? placeOfSupply;
  final String? companyGstin;
  final String? dispatchAddressName;
  final String? dispatchAddress;
  final String? portOfLoading;
  final String? portOfDischarge;
  final double? amountEligibleForCommission;
  final double? perPicked;
  final String? costCenter;
  final String? narration;
  final String? incoterm;
  final String? namedPlace;
  final int? isReverseCharge;
  final int? isExportWithGst;
  final String? gstCategory;
  final String? ecommerceGstin;
  final int? sms;
  final int? isThirdSo;
  final int? isSampleSo;

  ThirdSalesOrderModel({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.parent,
    this.parentfield,
    this.parenttype,
    this.idx,
    this.title,
    this.namingSeries,
    this.customer,
    this.customerName,
    this.orderType,
    this.skipDeliveryNote,
    this.amendedFrom,
    this.company,
    this.transactionDate,
    this.deliveryDate,
    this.poNo,
    this.poDate,
    this.taxId,
    this.customerAddress,
    this.addressDisplay,
    this.contactPerson,
    this.contactDisplay,
    this.contactPhone,
    this.contactMobile,
    this.contactEmail,
    this.companyAddress,
    this.companyAddressDisplay,
    this.shippingAddressName,
    this.shippingAddress,
    this.customerGroup,
    this.territory,
    this.currency,
    this.conversionRate,
    this.sellingPriceList,
    this.priceListCurrency,
    this.plcConversionRate,
    this.ignorePricingRule,
    this.setWarehouse,
    this.scanBarcode,
    this.totalQty,
    this.baseTotal,
    this.baseNetTotal,
    this.totalNetWeight,
    this.total,
    this.netTotal,
    this.taxCategory,
    this.shippingRule,
    this.taxesAndCharges,
    this.otherChargesCalculation,
    this.baseTotalTaxesAndCharges,
    this.totalTaxesAndCharges,
    this.loyaltyPoints,
    this.loyaltyAmount,
    this.couponCode,
    this.applyDiscountOn,
    this.baseDiscountAmount,
    this.additionalDiscountPercentage,
    this.discountAmount,
    this.baseGrandTotal,
    this.baseRoundingAdjustment,
    this.baseRoundedTotal,
    this.baseInWords,
    this.grandTotal,
    this.roundingAdjustment,
    this.roundedTotal,
    this.inWords,
    this.advancePaid,
    this.disableRoundedTotal,
    this.paymentTermsTemplate,
    this.tcName,
    this.terms,
    this.isInternalCustomer,
    this.representsCompany,
    this.interCompanyOrderReference,
    this.project,
    this.partyAccountCurrency,
    this.source,
    this.campaign,
    this.language,
    this.letterHead,
    this.selectPrintHeading,
    this.groupSameItems,
    this.status,
    this.deliveryStatus,
    this.perDelivered,
    this.perBilled,
    this.billingStatus,
    this.salesPartner,
    this.commissionRate,
    this.totalCommission,
    this.fromDate,
    this.toDate,
    this.autoRepeat,
    this.userTags,
    this.comments,
    this.assign,
    this.likedBy,
    this.seen,
    this.billingAddressGstin,
    this.customerGstin,
    this.placeOfSupply,
    this.companyGstin,
    this.dispatchAddressName,
    this.dispatchAddress,
    this.portOfLoading,
    this.portOfDischarge,
    this.amountEligibleForCommission,
    this.perPicked,
    this.costCenter,
    this.narration,
    this.incoterm,
    this.namedPlace,
    this.isReverseCharge,
    this.isExportWithGst,
    this.gstCategory,
    this.ecommerceGstin,
    this.sms,
    this.isThirdSo,
    this.isSampleSo,
  });

  factory ThirdSalesOrderModel.fromJson(Map<String, dynamic> json) {
    return ThirdSalesOrderModel(
      name: json['name'] as String?,
      creation: json['creation'] as String?,
      modified: json['modified'] as String?,
      modifiedBy: json['modified_by'] as String?,
      owner: json['owner'] as String?,
      docstatus: json['docstatus'] as int?,
      parent: json['parent'] as String?,
      parentfield: json['parentfield'] as String?,
      parenttype: json['parenttype'] as String?,
      idx: json['idx'] as int?,
      title: json['title'] as String?,
      namingSeries: json['naming_series'] as String?,
      customer: json['customer'] as String?,
      customerName: json['customer_name'] as String?,
      orderType: json['order_type'] as String?,
      skipDeliveryNote: json['skip_delivery_note'] as int?,
      amendedFrom: json['amended_from'] as String?,
      company: json['company'] as String?,
      transactionDate: json['transaction_date'] as String?,
      deliveryDate: json['delivery_date'] as String?,
      poNo: json['po_no'] as String?,
      poDate: json['po_date'] as String?,
      taxId: json['tax_id'] as String?,
      customerAddress: json['customer_address'] as String?,
      addressDisplay: json['address_display'] as String?,
      contactPerson: json['contact_person'] as String?,
      contactDisplay: json['contact_display'] as String?,
      contactPhone: json['contact_phone'] as String?,
      contactMobile: json['contact_mobile'] as String?,
      contactEmail: json['contact_email'] as String?,
      companyAddress: json['company_address'] as String?,
      companyAddressDisplay: json['company_address_display'] as String?,
      shippingAddressName: json['shipping_address_name'] as String?,
      shippingAddress: json['shipping_address'] as String?,
      customerGroup: json['customer_group'] as String?,
      territory: json['territory'] as String?,
      currency: json['currency'] as String?,
      conversionRate: (json['conversion_rate'] as num?)?.toDouble(),
      sellingPriceList: json['selling_price_list'] as String?,
      priceListCurrency: json['price_list_currency'] as String?,
      plcConversionRate: (json['plc_conversion_rate'] as num?)?.toDouble(),
      ignorePricingRule: json['ignore_pricing_rule'] as int?,
      setWarehouse: json['set_warehouse'] as String?,
      scanBarcode: json['scan_barcode'] as String?,
      totalQty: (json['total_qty'] as num?)?.toDouble(),
      baseTotal: (json['base_total'] as num?)?.toDouble(),
      baseNetTotal: (json['base_net_total'] as num?)?.toDouble(),
      totalNetWeight: (json['total_net_weight'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      netTotal: (json['net_total'] as num?)?.toDouble(),
      taxCategory: json['tax_category'] as String?,
      shippingRule: json['shipping_rule'] as String?,
      taxesAndCharges: json['taxes_and_charges'] as String?,
      otherChargesCalculation: json['other_charges_calculation'] as String?,
      baseTotalTaxesAndCharges: (json['base_total_taxes_and_charges'] as num?)
          ?.toDouble(),
      totalTaxesAndCharges:
      (json['total_taxes_and_charges'] as num?)?.toDouble(),
      loyaltyPoints: json['loyalty_points'] as int?,
      loyaltyAmount: (json['loyalty_amount'] as num?)?.toDouble(),
      couponCode: json['coupon_code'] as String?,
      applyDiscountOn: json['apply_discount_on'] as String?,
      baseDiscountAmount: (json['base_discount_amount'] as num?)?.toDouble(),
      additionalDiscountPercentage:
      (json['additional_discount_percentage'] as num?)?.toDouble(),
      discountAmount: (json['discount_amount'] as num?)?.toDouble(),
      baseGrandTotal: (json['base_grand_total'] as num?)?.toDouble(),
      baseRoundingAdjustment:
      (json['base_rounding_adjustment'] as num?)?.toDouble(),
      baseRoundedTotal: (json['base_rounded_total'] as num?)?.toDouble(),
      baseInWords: json['base_in_words'] as String?,
      grandTotal: (json['grand_total'] as num?)?.toDouble(),
      roundingAdjustment: (json['rounding_adjustment'] as num?)?.toDouble(),
      roundedTotal: (json['rounded_total'] as num?)?.toDouble(),
      inWords: json['in_words'] as String?,
      advancePaid: (json['advance_paid'] as num?)?.toDouble(),
      disableRoundedTotal: json['disable_rounded_total'] as int?,
      paymentTermsTemplate: json['payment_terms_template'] as String?,
      tcName: json['tc_name'] as String?,
      terms: json['terms'] as String?,
      isInternalCustomer: json['is_internal_customer'] as int?,
      representsCompany: json['represents_company'] as String?,
      interCompanyOrderReference:
      json['inter_company_order_reference'] as String?,
      project: json['project'] as String?,
      partyAccountCurrency: json['party_account_currency'] as String?,
      source: json['source'] as String?,
      campaign: json['campaign'] as String?,
      language: json['language'] as String?,
      letterHead: json['letter_head'] as String?,
      selectPrintHeading: json['select_print_heading'] as String?,
      groupSameItems: json['group_same_items'] as int?,
      status: json['status'] as String?,
      deliveryStatus: json['delivery_status'] as String?,
      perDelivered: (json['per_delivered'] as num?)?.toDouble(),
      perBilled: (json['per_billed'] as num?)?.toDouble(),
      billingStatus: json['billing_status'] as String?,
      salesPartner: json['sales_partner'] as String?,
      commissionRate: (json['commission_rate'] as num?)?.toDouble(),
      totalCommission: (json['total_commission'] as num?)?.toDouble(),
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      autoRepeat: json['auto_repeat'] as String?,
      userTags: json['user_tags'] as String?,
      comments: json['comments'] as String?,
      assign: json['assign'] as String?,
      likedBy: json['liked_by'] as String?,
      seen: json['seen'] as String?,
      billingAddressGstin: json['billing_address_gstin'] as String?,
      customerGstin: json['customer_gstin'] as String?,
      placeOfSupply: json['place_of_supply'] as String?,
      companyGstin: json['company_gstin'] as String?,
      dispatchAddressName: json['dispatch_address_name'] as String?,
      dispatchAddress: json['dispatch_address'] as String?,
      portOfLoading: json['port_of_loading'] as String?,
      portOfDischarge: json['port_of_discharge'] as String?,
      amountEligibleForCommission:
      (json['amount_eligible_for_commission'] as num?)?.toDouble(),
      perPicked: (json['per_picked'] as num?)?.toDouble(),
      costCenter: json['cost_center'] as String?,
      narration: json['narration'] as String?,
      incoterm: json['incoterm'] as String?,
      namedPlace: json['named_place'] as String?,
      isReverseCharge: json['is_reverse_charge'] as int?,
      isExportWithGst: json['is_export_with_gst'] as int?,
      gstCategory: json['gst_category'] as String?,
      ecommerceGstin: json['ecommerce_gstin'] as String?,
      sms: json['sms'] as int?,
      isThirdSo: json['is_third_so'] as int?,
      isSampleSo: json['is_sample_so'] as int?,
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
      'parent': parent,
      'parentfield': parentfield,
      'parenttype': parenttype,
      'idx': idx,
      'title': title,
      'naming_series': namingSeries,
      'customer': customer,
      'customer_name': customerName,
      'order_type': orderType,
      'skip_delivery_note': skipDeliveryNote,
      'amended_from': amendedFrom,
      'company': company,
      'transaction_date': transactionDate,
      'delivery_date': deliveryDate,
      'po_no': poNo,
      'po_date': poDate,
      'tax_id': taxId,
      'customer_address': customerAddress,
      'address_display': addressDisplay,
      'contact_person': contactPerson,
      'contact_display': contactDisplay,
      'contact_phone': contactPhone,
      'contact_mobile': contactMobile,
      'contact_email': contactEmail,
      'company_address': companyAddress,
      'company_address_display': companyAddressDisplay,
      'shipping_address_name': shippingAddressName,
      'shipping_address': shippingAddress,
      'customer_group': customerGroup,
      'territory': territory,
      'currency': currency,
      'conversion_rate': conversionRate,
      'selling_price_list': sellingPriceList,
      'price_list_currency': priceListCurrency,
      'plc_conversion_rate': plcConversionRate,
      'ignore_pricing_rule': ignorePricingRule,
      'set_warehouse': setWarehouse,
      'scan_barcode': scanBarcode,
      'total_qty': totalQty,
      'base_total': baseTotal,
      'base_net_total': baseNetTotal,
      'total_net_weight': totalNetWeight,
      'total': total,
      'net_total': netTotal,
      'tax_category': taxCategory,
      'shipping_rule': shippingRule,
      'taxes_and_charges': taxesAndCharges,
      'other_charges_calculation': otherChargesCalculation,
      'base_total_taxes_and_charges': baseTotalTaxesAndCharges,
      'total_taxes_and_charges': totalTaxesAndCharges,
      'loyalty_points': loyaltyPoints,
      'loyalty_amount': loyaltyAmount,
      'coupon_code': couponCode,
      'apply_discount_on': applyDiscountOn,
      'base_discount_amount': baseDiscountAmount,
      'additional_discount_percentage': additionalDiscountPercentage,
      'discount_amount': discountAmount,
      'base_grand_total': baseGrandTotal,
      'base_rounding_adjustment': baseRoundingAdjustment,
      'base_rounded_total': baseRoundedTotal,
      'base_in_words': baseInWords,
      'grand_total': grandTotal,
      'rounding_adjustment': roundingAdjustment,
      'rounded_total': roundedTotal,
      'in_words': inWords,
      'advance_paid': advancePaid,
      'disable_rounded_total': disableRoundedTotal,
      'payment_terms_template': paymentTermsTemplate,
      'tc_name': tcName,
      'terms': terms,
      'is_internal_customer': isInternalCustomer,
      'represents_company': representsCompany,
      'inter_company_order_reference': interCompanyOrderReference,
      'project': project,
      'party_account_currency': partyAccountCurrency,
      'source': source,
      'campaign': campaign,
      'language': language,
      'letter_head': letterHead,
      'select_print_heading': selectPrintHeading,
      'group_same_items': groupSameItems,
      'status': status,
      'delivery_status': deliveryStatus,
      'per_delivered': perDelivered,
      'per_billed': perBilled,
      'billing_status': billingStatus,
      'sales_partner': salesPartner,
      'commission_rate': commissionRate,
      'total_commission': totalCommission,
      'from_date': fromDate,
      'to_date': toDate,
      'auto_repeat': autoRepeat,
      'user_tags': userTags,
      'comments': comments,
      'assign': assign,
      'liked_by': likedBy,
      'seen': seen,
      'billing_address_gstin': billingAddressGstin,
      'customer_gstin': customerGstin,
      'place_of_supply': placeOfSupply,
      'company_gstin': companyGstin,
      'dispatch_address_name': dispatchAddressName,
      'dispatch_address': dispatchAddress,
      'port_of_loading': portOfLoading,
      'port_of_discharge': portOfDischarge,
      'amount_eligible_for_commission': amountEligibleForCommission,
      'per_picked': perPicked,
      'cost_center': costCenter,
      'narration': narration,
      'incoterm': incoterm,
      'named_place': namedPlace,
      'is_reverse_charge': isReverseCharge,
      'is_export_with_gst': isExportWithGst,
      'gst_category': gstCategory,
      'ecommerce_gstin': ecommerceGstin,
      'sms': sms,
      'is_third_so': isThirdSo,
      'is_sample_so': isSampleSo,
    };
  }
}

