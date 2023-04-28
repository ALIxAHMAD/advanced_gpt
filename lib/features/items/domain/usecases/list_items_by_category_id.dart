import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/item.dart';
import '../repositories/items.dart';

// List items use case that will be used in our presentation
class ListItemsByCategoryIdUseCase {
  final ItemsRepository repository;

  ListItemsByCategoryIdUseCase(this.repository);

  Future<Either<Failure, Items>> call(String categoryId) {
    return repository.listItemsByCategoryId(categoryId);
  }
}
