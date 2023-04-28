import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/items.dart';

// Delete item use case that will be used in our presentation
class DeleteItemUseCase {
  final ItemsRepository repository;

  DeleteItemUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deleteItem(id);
  }
}
