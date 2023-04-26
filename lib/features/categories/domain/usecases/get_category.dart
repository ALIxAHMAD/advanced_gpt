import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:advanced_gpt/features/categories/domain/repositories/category.dart';
import 'package:dartz/dartz.dart';

// Get category use case that will be used in our presentation
class GetCategoryUseCase {
  final CategoriesRepository repository;

  GetCategoryUseCase(this.repository);

  Future<Either<Failure, Category>> call(String id) {
    return repository.getCategory(id);
  }
}
