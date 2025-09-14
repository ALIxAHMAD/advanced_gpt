import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/category.dart';
import '../repositories/category.dart';

// List categories use case that will be used in our presentation
class ListCategoriesUseCase {
  final CategoriesRepository repository;

  ListCategoriesUseCase(this.repository);

  Future<Either<Failure, Categories>> call() {
    return repository.listCategories();
  }
}
