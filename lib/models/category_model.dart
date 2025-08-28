class CategoryModel {
  String? categoryName;
  String? imageUrl;

  CategoryModel({this.categoryName, this.imageUrl});

  // Optional: If you ever get categories from JSON
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      categoryName: json["categoryName"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "categoryName": categoryName,
      "imageUrl": imageUrl,
    };
  }
}
