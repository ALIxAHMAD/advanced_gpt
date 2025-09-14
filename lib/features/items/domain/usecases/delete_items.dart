import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/items.dart';

// Delete items use case that will be used in our presentation
class DeleteItemsUseCase {
  final ItemsRepository repository;

  DeleteItemsUseCase(this.repository);

  Future<Either<Failure, Success>> call(String categoryId) {
    return repository.deleteItems(categoryId);
  }
}
