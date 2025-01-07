class BrandNameModel {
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
  final String? brand;
  final String? description;
  final String? userTags;
  final String? comments;
  final String? assign;
  final String? likedBy;
  final String? image;

  BrandNameModel({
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
    this.brand,
    this.description,
    this.userTags,
    this.comments,
    this.assign,
    this.likedBy,
    this.image,
  });

  // Factory method to create an instance from JSON
  factory BrandNameModel.fromJson(Map<String, dynamic> json) {
    return BrandNameModel(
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
      brand: json['brand'] as String?,
      description: json['description'] as String?,
      userTags: json['_user_tags'] as String?,
      comments: json['_comments'] as String?,
      assign: json['_assign'] as String?,
      likedBy: json['_liked_by'] as String?,
      image: json['image'] as String?,
    );
  }

  // Method to convert a list of dynamic JSON objects to a list of ProductModel instances
  static List<BrandNameModel>? fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null) return null;
    return jsonList.map((json) => BrandNameModel.fromJson(json)).toList();
  }

  // Method to convert an instance to JSON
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
      'brand': brand,
      'description': description,
      '_user_tags': userTags,
      '_comments': comments,
      '_assign': assign,
      '_liked_by': likedBy,
      'image': image,
    };
  }
}
