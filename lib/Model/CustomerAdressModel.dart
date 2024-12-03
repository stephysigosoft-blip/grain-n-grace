class CustomerAddressModel {
  final bool? success;
  final List<String>? addresses;

  CustomerAddressModel({this.success, this.addresses});
  factory CustomerAddressModel.fromJson(Map<String, dynamic> json) {
    return CustomerAddressModel(
      success: json['success'] as bool?,
      addresses: json['adresses'] != null
          ? List<String>.from(json['adresses'] as List)
          : null,
    );
  }
}
