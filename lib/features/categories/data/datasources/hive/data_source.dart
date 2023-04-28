// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/main.dart';
import 'package:hive/hive.dart';

import 'package:advanced_gpt/core/util/helper/uuid.dart';
import 'package:advanced_gpt/features/categories/data/datasources/local_data_source.dart';
import 'package:advanced_gpt/features/categories/data/models/category.dart';

// Hive implementation of our categories local data source
class HiveCategoriesDataSource implements CategoriesLocalDataSource {
  final categoriesBox = Hive.box<CategoryModel>(categoriesBoxName);

  @override
  Future<String> createCategory(String name) async {
    final id = randomId();
    final category = CategoryModel(id: id, name: name);
    await categoriesBox.put(id, category);
    return id;
  }

  @override
  Future<void> deleteCategory(String id) async {
    await categoriesBox.delete(id);
  }

  @override
  Future<CategoryModel> getCategory(String id) async {
    final category = categoriesBox.get(id);
    if (category == null) {
      throw Exception("Category not found");
    }
    return category;
  }

  @override
  Future<CategoriesModel> listCategories() async {
    final categories = categoriesBox.values.toList();
    return CategoriesModel(categories: categories);
  }

  @override
  Future<void> updateCategory(String name, String id) async {
    final category = categoriesBox.get(id);
    if (category == null) {
      throw Exception("Category not found");
    }
    final updatedCategory = CategoryModel(id: id, name: name);
    await categoriesBox.put(id, updatedCategory);
  }
}
