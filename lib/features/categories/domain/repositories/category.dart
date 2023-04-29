import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../entities/category.dart';

// Categories repository abstract class
abstract class CategoriesRepository {
  // list the stored categories
  Future<Either<Failure, Categories>> listCategories();
  // get a specific category by its id
  Future<Either<Failure, Category>> getCategory(String id);
  // create a new category with name and return its id
  Future<Either<Failure, Id>> createCategory(String name);
  // update category by its id
  Future<Either<Failure, Success>> updateCategory(String name, String id);
  // delete category by its id
  Future<Either<Failure, Success>> deleteCategory(String id);
}
