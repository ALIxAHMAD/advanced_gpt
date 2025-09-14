import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/category.dart';

// Delete category use case that will be used in our presentation
class DeleteCategoryUseCase {
  final CategoriesRepository repository;

  DeleteCategoryUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deleteCategory(id);
  }
}
