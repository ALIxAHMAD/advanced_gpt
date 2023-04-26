import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/categories/domain/repositories/category.dart';
import 'package:dartz/dartz.dart';

// Update category use case that will be used in our presentation
class UpdateCategoryUseCase {
  final CategoriesRepository repository;

  UpdateCategoryUseCase(this.repository);

  Future<Either<Failure, Success>> call(String name, String id) {
    return repository.updateCategory(name, id);
  }
}
