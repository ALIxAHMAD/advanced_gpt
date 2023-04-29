import '../../../../core/result/failure.dart';
import '../../../../core/util/helper/id.dart';
import '../repositories/category.dart';
import 'package:dartz/dartz.dart';

// Create category use case that will be used in our presentation
class CreateCategoryUseCase {
  final CategoriesRepository repository;

  CreateCategoryUseCase(this.repository);

  Future<Either<Failure, Id>> call(String name) {
    return repository.createCategory(name);
  }
}
