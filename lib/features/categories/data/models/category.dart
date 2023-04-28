// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 0)
class CategoryModel extends HiveObject {
  @HiveField(0)
  final String name;
  @HiveField(1)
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

class CategoriesModel extends HiveObject {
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
