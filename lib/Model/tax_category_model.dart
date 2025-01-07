class TaxCategoryModel {
  final String? name;

  TaxCategoryModel({this.name});
  factory TaxCategoryModel.fromJson(Map<String, dynamic> json) {
    return TaxCategoryModel(
      name: json['name'] as String?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
  static List<TaxCategoryModel>? fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null || jsonList.isEmpty) return null;
    return jsonList.map((json) => TaxCategoryModel.fromJson(json as Map<String, dynamic>)).toList();
  }
  @override
  String toString() {
    return 'TaxCategoryModel(name: $name)';
  }
}
