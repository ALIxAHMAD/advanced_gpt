import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:dartz/dartz.dart';

// Delete items use case that will be used in our presentation
class DeleteItemsUseCase {
  final ItemsRepository repository;

  DeleteItemsUseCase(this.repository);

  Future<Either<Failure, Success>> call(String categoryId) {
    return repository.deleteItems(categoryId);
  }
}
