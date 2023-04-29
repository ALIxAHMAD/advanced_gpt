import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:advanced_gpt/features/items/data/models/item.dart';

abstract class ItemsLocalDataSource {
  // create a new item in data source with name and return its id
  Future<Id> createItem(
    String title,
    String body,
    String categoryId,
  );
  // List all saved items in data source by category id
  Future<ItemsModel> listItemsByCategoryId(String categoryId);
  // get a specific item from our data source by its id
  Future<ItemModel> getItem(String id);
  // delete a specific item from our data source by its id
  Future<void> deleteItem(String id);
  // delete all items from our data source by their category id
  Future<void> deleteItems(String categoryId);
}
