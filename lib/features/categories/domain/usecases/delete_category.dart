import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/categories/domain/repositories/category.dart';
import 'package:dartz/dartz.dart';

// Delete category use case that will be used in our presentation
class DeleteCategoryUseCase {
  final CategoriesRepository repository;

  DeleteCategoryUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deleteCategory(id);
  }
}
