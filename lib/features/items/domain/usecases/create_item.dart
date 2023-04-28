import '../../../../core/result/failure.dart';
import '../repositories/items.dart';
import 'package:dartz/dartz.dart';

// Create item use case that will be used in our presentation
class CreateItemUSeCase {
  final ItemsRepository repository;

  CreateItemUSeCase(this.repository);

  Future<Either<Failure, String>> call(String title, String body) {
    return repository.createItem(title, body);
  }
}
