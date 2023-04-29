import 'package:advanced_gpt/core/util/helper/id.dart';

import '../models/category.dart';

abstract class CategoriesLocalDataSource {
  // list all saved categories from data source
  Future<CategoriesModel> listCategories();
  // get a specific category from our data source by its id
  Future<CategoryModel> getCategory(String id);
  // create a new category in data source with name and return its id
  Future<Id> createCategory(String name);
  // update the name of the category in data source by its id
  Future<void> updateCategory(String name, String id);
  // delete the category in data source by its id
  Future<void> deleteCategory(String id);
}
