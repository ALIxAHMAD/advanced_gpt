import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/category.dart';
import '../repositories/category.dart';

// Get category use case that will be used in our presentation
class GetCategoryUseCase {
  final CategoriesRepository repository;

  GetCategoryUseCase(this.repository);

  Future<Either<Failure, Category>> call(String id) {
    return repository.getCategory(id);
  }
}
