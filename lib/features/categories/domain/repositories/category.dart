import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:dartz/dartz.dart';

// Categories repository abstract class
abstract class CategoriesRepository {
  // list the stored categories
  Future<Either<Failure, Categories>> listCategories();
  // get a specific category by its id
  Future<Either<Failure, Category>> getCategory(String id);
  // create a new category with name and return its id
  Future<Either<Failure, String>> createCategory(String name);
  // update category by its id
  Future<Either<Failure, Success>> updateCategory(String name, String id);
  // delete category by its id
  Future<Either<Failure, Success>> deleteCategory(String id);
}
