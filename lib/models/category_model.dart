import 'dart:ffi';

class CategoryModel {
  final String imageUrl ;
  final String categoryName;

  CategoryModel({required this.imageUrl, required this.categoryName});
}

 class Categories {
  static const String sport = "sport";
  static const String business = "business";
  static const String health = "health";
  static const String science = "science";
  static const String technology = "technology";
  static const String entertainment = "entertainment";
}