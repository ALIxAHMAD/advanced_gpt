import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/category.dart';

// Update category use case that will be used in our presentation
class UpdateCategoryUseCase {
  final CategoriesRepository repository;

  UpdateCategoryUseCase(this.repository);

  Future<Either<Failure, Success>> call(String name, String id) {
    return repository.updateCategory(name, id);
  }
}
