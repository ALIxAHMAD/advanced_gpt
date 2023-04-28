// Items repository abstract class
import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:dartz/dartz.dart';

import '../entities/item.dart';

// Items repository abstract class
abstract class ItemsRepository {
  // List all items by category id
  Future<Either<Failure, Items>> listItemsByCategoryId(String categoryId);
  // Get a specific item by its id
  Future<Either<Failure, Item>> getItem(String id);
  // create a new item with title and body, return its id
  Future<Either<Failure, String>> createItem(String title, String body);
  // Delete Item by its id
  Future<Either<Failure, Success>> deleteItem(String id);
  // Item's body completion from chat gpt by roles messages
  Future<Either<Failure, Success>> itemBodyCompletion(
    String system,
    String user,
    String assistant,
  );
}
