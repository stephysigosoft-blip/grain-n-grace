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
  final String? primaryCustomer;
  final String? secondaryCustomer;
  final List<Item>? items;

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
    this.primaryCustomer,
    this.secondaryCustomer,
    this.items,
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
      primaryCustomer: json["primary_customer"] as String?,
      secondaryCustomer: json["secondary_customer"] as String?,
      items: json['items'] != null
          ? List<Item>.from(json['items'].map((item) => Item.fromJson(item)))
          : null,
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
      "primary_customer":primaryCustomer,
      "secondary_customer":secondaryCustomer,
      'items': items?.map((item) => item.toJson()).toList(),
    };
  }}


  class Item {
  final dynamic name;
  final dynamic creation;
  final dynamic modified;
  final dynamic modifiedBy;
  final dynamic owner;
  final dynamic docstatus;
  final dynamic parent;
  final dynamic parentfield;
  final dynamic parenttype;
  final dynamic idx;
  final dynamic itemCode;
  final dynamic customerItemCode;
  final dynamic ensureDeliveryBasedOnProducedSerialNo;
  final dynamic deliveryDate;
  final dynamic itemName;
  final dynamic description;
  final dynamic itemGroup;
  final dynamic brand;
  final dynamic image;
  final dynamic qty;
  final dynamic stockUom;
  final dynamic uom;
  final dynamic conversionFactor;
  final dynamic stockQty;
  final dynamic priceListRate;
  final dynamic basePriceListRate;
  final dynamic marginType;
  final dynamic marginRateOrAmount;
  final dynamic rateWithMargin;
  final dynamic discountPercentage;
  final dynamic discountAmount;
  final dynamic baseRateWithMargin;
  final dynamic rate;
  final dynamic amount;
  final dynamic itemTaxTemplate;
  final dynamic baseRate;
  final dynamic baseAmount;
  final dynamic pricingRules;
  final dynamic stockUomRate;
  final dynamic isFreeItem;
  final dynamic netRate;
  final dynamic netAmount;
  final dynamic baseNetRate;
  final dynamic baseNetAmount;
  final dynamic billedAmt;
  final dynamic valuationRate;
  final dynamic grossProfit;
  final dynamic deliveredBySupplier;
  final dynamic supplier;
  final  dynamic weightPerUnit;
  final dynamic totalWeight;
  final dynamic weightUom;
  final dynamic warehouse;
  final dynamic targetWarehouse;
  final dynamic prevdocDocname;
  final dynamic againstBlanketOrder;
  final dynamic blanketOrder;
  final dynamic blanketOrderRate;
  final dynamic bomNo;
  final dynamic projectedQty;
  final dynamic actualQty;
  final dynamic orderedQty;
  final dynamic plannedQty;
  final dynamic workOrderQty;
  final dynamic deliveredQty;
  final dynamic producedQty;
  final dynamic returnedQty;
  final dynamic additionalNotes;
  final dynamic pageBreak;
  final dynamic itemTaxRate;
  final dynamic transactionDate;
  final dynamic gstHsnCode;
  final dynamic isNilExempt;
  final dynamic isNonGst;
  final dynamic grantCommission;
  final dynamic pickedQty;
  final dynamic quotationItem;
  final dynamic productionPlanQty;
  final dynamic materialRequest;
  final dynamic purchaseOrder;
  final dynamic materialRequestItem;
  final dynamic purchaseOrderItem;
  final dynamic gstTreatment;
  final dynamic taxableValue;
  final dynamic igstRate;
  final dynamic cgstRate;
  final dynamic sgstRate;
  final dynamic cessRate;
  final dynamic cessNonAdvolRate;
  final dynamic igstAmount;
  final dynamic cgstAmount;
  final dynamic sgstAmount;
  final dynamic cessAmount;
  final dynamic cessNonAdvolAmount;
  final dynamic packageSize;
  final dynamic isStockItem;
  final dynamic reserveStock;
  final dynamic stockReservedQty;
  final dynamic companyTotalStock;

  Item({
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
  this.itemCode,
  this.customerItemCode,
  this.ensureDeliveryBasedOnProducedSerialNo,
  this.deliveryDate,
  this.itemName,
  this.description,
  this.itemGroup,
  this.brand,
  this.image,
  this.qty,
  this.stockUom,
  this.uom,
  this.conversionFactor,
  this.stockQty,
  this.priceListRate,
  this.basePriceListRate,
  this.marginType,
  this.marginRateOrAmount,
  this.rateWithMargin,
  this.discountPercentage,
  this.discountAmount,
  this.baseRateWithMargin,
  this.rate,
  this.amount,
  this.itemTaxTemplate,
  this.baseRate,
  this.baseAmount,
  this.pricingRules,
  this.stockUomRate,
  this.isFreeItem,
  this.netRate,
  this.netAmount,
  this.baseNetRate,
  this.baseNetAmount,
  this.billedAmt,
  this.valuationRate,
  this.grossProfit,
  this.deliveredBySupplier,
  this.supplier,
  this.weightPerUnit,
  this.totalWeight,
  this.weightUom,
  this.warehouse,
  this.targetWarehouse,
  this.prevdocDocname,
  this.againstBlanketOrder,
  this.blanketOrder,
  this.blanketOrderRate,
  this.bomNo,
  this.projectedQty,
  this.actualQty,
  this.orderedQty,
  this.plannedQty,
  this.workOrderQty,
  this.deliveredQty,
  this.producedQty,
  this.returnedQty,
  this.additionalNotes,
  this.pageBreak,
  this.itemTaxRate,
  this.transactionDate,
  this.gstHsnCode,
  this.isNilExempt,
  this.isNonGst,
  this.grantCommission,
  this.pickedQty,
  this.quotationItem,
  this.productionPlanQty,
  this.materialRequest,
  this.purchaseOrder,
  this.materialRequestItem,
  this.purchaseOrderItem,
  this.gstTreatment,
  this.taxableValue,
  this.igstRate,
  this.cgstRate,
  this.sgstRate,
  this.cessRate,
  this.cessNonAdvolRate,
  this.igstAmount,
  this.cgstAmount,
  this.sgstAmount,
  this.cessAmount,
  this.cessNonAdvolAmount,
  this.packageSize,
  this.isStockItem,
  this.reserveStock,
  this.stockReservedQty,
  this.companyTotalStock,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
  return Item(
  name: json['name'],
  creation: json['creation'],
  modified: json['modified'],
  modifiedBy: json['modified_by'],
  owner: json['owner'],
  docstatus: json['docstatus'],
  parent: json['parent'],
  parentfield: json['parentfield'],
  parenttype: json['parenttype'],
  idx: json['idx'],
  itemCode: json['item_code'],
  customerItemCode: json['customer_item_code'],
  ensureDeliveryBasedOnProducedSerialNo: json['ensure_delivery_based_on_produced_serial_no'],
  deliveryDate: json['delivery_date'],
  itemName: json['item_name'],
  description: json['description'],
  itemGroup: json['item_group'],
  brand: json['brand'],
  image: json['image'],
  qty: (json['qty'] as num?)?.toDouble(),
  stockUom: json['stock_uom'],
  uom: json['uom'],
  conversionFactor: (json['conversion_factor'] as num?)?.toDouble(),
  stockQty: (json['stock_qty'] as num?)?.toDouble(),
  priceListRate: (json['price_list_rate'] as num?)?.toDouble(),
  basePriceListRate: (json['base_price_list_rate'] as num?)?.toDouble(),
  marginType: json['margin_type'],
  marginRateOrAmount: (json['margin_rate_or_amount'] as num?)?.toDouble(),
  rateWithMargin: (json['rate_with_margin'] as num?)?.toDouble(),
  discountPercentage: (json['discount_percentage'] as num?)?.toDouble(),
  discountAmount: (json['discount_amount'] as num?)?.toDouble(),
  baseRateWithMargin: (json['base_rate_with_margin'] as num?)?.toDouble(),
  rate: (json['rate'] as num?)?.toDouble(),
  amount: (json['amount'] as num?)?.toDouble(),
  itemTaxTemplate: json['item_tax_template'],
  baseRate: (json['base_rate'] as num?)?.toDouble(),
  baseAmount: (json['base_amount'] as num?)?.toDouble(),
  pricingRules: json['pricing_rules'],
  stockUomRate: (json['stock_uom_rate'] as num?)?.toDouble(),
  isFreeItem: json['is_free_item'],
  netRate: (json['net_rate'] as num?)?.toDouble(),
  netAmount: (json['net_amount'] as num?)?.toDouble(),
  baseNetRate: (json['base_net_rate'] as num?)?.toDouble(),
  baseNetAmount: (json['base_net_amount'] as num?)?.toDouble(),
  billedAmt: (json['billed_amt'] as num?)?.toDouble(),
  valuationRate: (json['valuation_rate'] as num?)?.toDouble(),
  grossProfit: (json['gross_profit'] as num?)?.toDouble(),
  deliveredBySupplier: json['delivered_by_supplier'],
  supplier: json['supplier'],
  weightPerUnit: (json['weight_per_unit'] as num?)?.toDouble(),
  totalWeight: (json['total_weight'] as num?)?.toDouble(),
  weightUom: json['weight_uom'],
  warehouse: json['warehouse'],
  targetWarehouse: json['target_warehouse'],
  prevdocDocname: json['prevdoc_docname'],
  againstBlanketOrder: json['against_blanket_order'],
  blanketOrder: json['blanket_order'],
  blanketOrderRate: (json['blanket_order_rate'] as num?)?.toDouble(),
  bomNo: json['bom_no'],
  projectedQty: (json['projected_qty'] as num?)?.toDouble(),
  actualQty: (json['actual_qty'] as num?)?.toDouble(),
  orderedQty: (json['ordered_qty'] as num?)?.toDouble(),
  plannedQty: (json['planned_qty'] as num?)?.toDouble(),
  workOrderQty: (json['work_order_qty'] as num?)?.toDouble(),
  deliveredQty: (json['delivered_qty'] as num?)?.toDouble(),
  producedQty: (json['produced_qty'] as num?)?.toDouble(),
  returnedQty: (json['returned_qty'] as num?)?.toDouble(),
  additionalNotes: json['additional_notes'],
  pageBreak: json['page_break'],
  itemTaxRate: json['item_tax_rate'],
  transactionDate: json['transaction_date'],
  gstHsnCode: json['gst_hsn_code'],
  isNilExempt: json['is_nil_exempt'],
  isNonGst: json['is_non_gst'],
  grantCommission: json['grant_commission'],
  pickedQty: (json['picked_qty'] as num?)?.toDouble(),
  quotationItem: json['quotation_item'],
  productionPlanQty: (json['production_plan_qty'] as num?)?.toDouble(),
  materialRequest: json['material_request'],
  purchaseOrder: json['purchase_order'],
  materialRequestItem: json['material_request_item'],
  purchaseOrderItem: json['purchase_order_item'],
  gstTreatment: json['gst_treatment'],
  taxableValue: (json['taxable_value'] as num?)?.toDouble(),
  igstRate: (json['igst_rate'] as num?)?.toDouble(),
  cgstRate: (json['cgst_rate'] as num?)?.toDouble(),
  sgstRate: (json['sgst_rate'] as num?)?.toDouble(),
  cessRate: (json['cess_rate'] as num?)?.toDouble(),
  cessNonAdvolRate: (json['cess_non_advol_rate'] as num?)?.toDouble(),
  igstAmount: (json['igst_amount'] as num?)?.toDouble(),
  cgstAmount: (json['cgst_amount'] as num?)?.toDouble(),
  sgstAmount: (json['sgst_amount'] as num?)?.toDouble(),
  cessAmount: (json['cess_amount'] as num?)?.toDouble(),
  cessNonAdvolAmount: (json['cess_non_advol_amount'] as num?)?.toDouble(),
  packageSize: json['package_size'],
  isStockItem: json['is_stock_item'],
  reserveStock: json['reserve_stock'],
  stockReservedQty: (json['stock_reserved_qty'] as num?)?.toDouble(),
  companyTotalStock: (json['company_total_stock'] as num?)?.toDouble(),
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
  'item_code': itemCode,
  'customer_item_code': customerItemCode,
  'ensure_delivery_based_on_produced_serial_no': ensureDeliveryBasedOnProducedSerialNo,
  'delivery_date': deliveryDate,
  'item_name': itemName,
  'description': description,
  'item_group': itemGroup,
  'brand': brand,
  'image': image,
  'qty': qty,
  'stock_uom': stockUom,
  'uom': uom,
  'conversion_factor': conversionFactor,
  'stock_qty': stockQty,
  'price_list_rate': priceListRate,
  'base_price_list_rate': basePriceListRate,
  'margin_type': marginType,
  'margin_rate_or_amount': marginRateOrAmount,
  'rate_with_margin': rateWithMargin,
  'discount_percentage': discountPercentage,
  'discount_amount': discountAmount,
  'base_rate_with_margin': baseRateWithMargin,
  'rate': rate,
  'amount': amount,
  'item_tax_template': itemTaxTemplate,
  'base_rate': baseRate,
  'base_amount': baseAmount,
  'pricing_rules': pricingRules,
  'stock_uom_rate': stockUomRate,
  'is_free_item': isFreeItem,
  'net_rate': netRate,
  'net_amount': netAmount,
  'base_net_rate': baseNetRate,
  'base_net_amount': baseNetAmount,
  'billed_amt': billedAmt,
  'valuation_rate': valuationRate,
  'gross_profit': grossProfit,
  'delivered_by_supplier': deliveredBySupplier,
  'supplier': supplier,
  'weight_per_unit': weightPerUnit,
  'total_weight': totalWeight,
  'weight_uom': weightUom,
  'warehouse': warehouse,
  'target_warehouse': targetWarehouse,
  'prevdoc_docname': prevdocDocname,
  'against_blanket_order': againstBlanketOrder,
  'blanket_order': blanketOrder,
  'blanket_order_rate': blanketOrderRate,
  'bom_no': bomNo,
  'projected_qty': projectedQty,
  'actual_qty': actualQty,
  'ordered_qty': orderedQty,
  'planned_qty': plannedQty,
  'work_order_qty': workOrderQty,
  'delivered_qty': deliveredQty,
  'produced_qty': producedQty,
  'returned_qty': returnedQty,
  'additional_notes': additionalNotes,
  'page_break': pageBreak,
  'item_tax_rate': itemTaxRate,
  'transaction_date': transactionDate,
  'gst_hsn_code': gstHsnCode,
  'is_nil_exempt': isNilExempt,
  'is_non_gst': isNonGst,
  'grant_commission': grantCommission,
  'picked_qty': pickedQty,
  'quotation_item': quotationItem,
  'production_plan_qty': productionPlanQty,
  'material_request': materialRequest,
  'purchase_order': purchaseOrder,
  'material_request_item': materialRequestItem,
  'purchase_order_item': purchaseOrderItem,
  'gst_treatment': gstTreatment,
  'taxable_value': taxableValue,
  'igst_rate': igstRate,
  'cgst_rate': cgstRate,
  'sgst_rate': sgstRate,
  'cess_rate': cessRate,
  'cess_non_advol_rate': cessNonAdvolRate,
  'igst_amount': igstAmount,
  'cgst_amount': cgstAmount,
  'sgst_amount': sgstAmount,
  'cess_amount': cessAmount,
  'cess_non_advol_amount': cessNonAdvolAmount,
  'package_size': packageSize,
  'is_stock_item': isStockItem,
  'reserve_stock': reserveStock,
  'stock_reserved_qty': stockReservedQty,
  'company_total_stock': companyTotalStock,
  };
}}
