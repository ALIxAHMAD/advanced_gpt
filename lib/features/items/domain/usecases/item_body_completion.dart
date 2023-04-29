import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../entities/item.dart';
import '../repositories/items.dart';

// Item body completion use case that will be used in our presentation
class ItemBodyCompletionUseCase {
  final ItemsRepository repository;

  ItemBodyCompletionUseCase(this.repository);

  Future<Either<Failure, ItemBodyCompletion>> call(
    String system,
    String user,
    String assistant,
  ) {
    return repository.itemBodyCompletion(system, user, assistant);
  }
}
