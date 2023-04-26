import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:advanced_gpt/features/categories/domain/repositories/category.dart';
import 'package:dartz/dartz.dart';

// List categories use case that will be used in our presentation
class ListCategoriesUseCase {
  final CategoriesRepository repository;

  ListCategoriesUseCase(this.repository);

  Future<Either<Failure, Categories>> call() {
    return repository.listCategories();
  }
}
