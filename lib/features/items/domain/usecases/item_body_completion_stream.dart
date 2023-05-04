// Item body completion stream use case that will be used in our presentation
import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/item.dart';
import '../repositories/items.dart';

class ItemBodyCompletionStreamUseCase {
  final ItemsRepository repository;

  ItemBodyCompletionStreamUseCase(this.repository);

  Future<Either<Failure, Stream<ItemBodyCompletion>>> call(
    String system,
    String user,
    String assistant,
  ) {
    return repository.itemBodyCompletionStream(system, user, assistant);
  }
}
