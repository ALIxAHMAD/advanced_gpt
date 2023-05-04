// ignore_for_file: public_member_api_docs, sort_constructors_first
// Items repository abstract class
import 'package:dartz/dartz.dart';

import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';

import '../../../../core/util/helper/id.dart';
import '../entities/item.dart';

// Items repository abstract class
abstract class ItemsRepository {
  // List all items by category id
  Future<Either<Failure, Items>> listItemsByCategoryId(String categoryId);
  // Get a specific item by its id
  Future<Either<Failure, Item>> getItem(String id);
  // create a new item with title body and category id, return its id
  Future<Either<Failure, Id>> createItem(
    String title,
    String body,
    String categoryId,
  );
  // Delete Item by its id
  Future<Either<Failure, Success>> deleteItem(String id);
  // Delete all Items by category id
  Future<Either<Failure, Success>> deleteItems(String categoryId);
  // Item's body completion from chat gpt by roles messages
  Future<Either<Failure, ItemBodyCompletion>> itemBodyCompletion(
    String system,
    String user,
    String assistant,
  );
  Future<Either<Failure, Stream<ItemBodyCompletion>>> itemBodyCompletionStream(
    String system,
    String user,
    String assistant,
  );
}
