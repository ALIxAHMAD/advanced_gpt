import '../../../../core/result/failure.dart';
import '../entities/item.dart';
import '../repositories/items.dart';
import 'package:dartz/dartz.dart';

// Get item use case that will be used in our presentation
class GetItemUseCase {
  final ItemsRepository repository;

  GetItemUseCase(this.repository);

  Future<Either<Failure, Item>> call(String id) {
    return repository.getItem(id);
  }
}
