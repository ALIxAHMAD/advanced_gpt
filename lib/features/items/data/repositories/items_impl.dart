import '../../domain/entities/item.dart';
import '../../../../core/result/success.dart';
import '../../../../core/result/failure.dart';
import '../../domain/repositories/items.dart';
import 'package:dartz/dartz.dart';

class ItemsRepositoryImpl implements ItemsRepository {
  @override
  Future<Either<Failure, String>> createItem(String title, String body) {
    // TODO: implement createItem
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Success>> deleteItem(String id) {
    // TODO: implement deleteItem
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Item>> getItem(String id) {
    // TODO: implement getItem
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Success>> itemBodyCompletion(
      String system, String user, String assistant) {
    // TODO: implement itemBodyCompletion
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Items>> listItemsByCategoryId(String categoryId) {
    // TODO: implement listItemsByCategoryId
    throw UnimplementedError();
  }
}
