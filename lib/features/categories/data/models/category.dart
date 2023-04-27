// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';

class CategoryModel {
  final String name;
  final String id;
  CategoryModel({
    required this.name,
    required this.id,
  });

  // Map the category model to entity category
  Category toEntityCategory() {
    return Category(
      name: name,
      id: id,
    );
  }
}

class CategoriesModel {
  final List<CategoryModel> categories;

  CategoriesModel({
    required this.categories,
  });

  // Map the categories model to entity categories
  Categories toEntityCategories() {
    return Categories(
      categories: categories
          .map(
            (e) => e.toEntityCategory(),
          )
          .toList(),
    );
  }
}
