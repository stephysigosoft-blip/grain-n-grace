class ViewThirdCustomerModel {
  String? name;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? owner;
  int? docstatus;
  int? idx;
  String? customer;
  String? secondaryCustomer;
  String? primaryCustomer;
  String? mobileNo;
  String? image;
  String? shopAddress;
  String? route;

  ViewThirdCustomerModel({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.idx,
    this.customer,
    this.secondaryCustomer,
    this.primaryCustomer,
    this.mobileNo,
    this.image,
    this.shopAddress,
    this.route,
  });

  factory ViewThirdCustomerModel.fromJson(Map<String, dynamic> json) {
    return ViewThirdCustomerModel(
      name: json['name'] as String?,
      creation: json['creation'] as String?,
      modified: json['modified'] as String?,
      modifiedBy: json['modified_by'] as String?,
      owner: json['owner'] as String?,
      docstatus: json['docstatus'] as int?,
      idx: json['idx'] as int?,
      customer: json['customer'] as String?,
      secondaryCustomer: json['secondary_customer'] as String?,
      primaryCustomer: json['primary_customer'] as String?,
      mobileNo: json['mobile_no'] as String?,
      image: json['image'] as String?,
      shopAddress: json['shop_address'] as String?,
      route: json['route'] as String?,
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
      'idx': idx,
      'customer': customer,
      'secondary_customer': secondaryCustomer,
      'primary_customer': primaryCustomer,
      'mobile_no': mobileNo,
      'image': image,
      "shop_address":shopAddress,
      'route':route
    };
  }
}
