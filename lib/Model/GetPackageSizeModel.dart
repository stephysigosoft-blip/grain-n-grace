class GetPackageSizeModel {
  final bool? success;
  final List<double>? message;

  GetPackageSizeModel({this.success, this.message});

  factory GetPackageSizeModel.fromJson(Map<String, dynamic> json) {
    return GetPackageSizeModel(
      success: json['success'] as bool?,
      message: (json['message'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble() ?? 0.0)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}
