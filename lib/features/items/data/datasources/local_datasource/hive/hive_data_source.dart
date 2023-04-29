import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:advanced_gpt/features/items/data/datasources/local_datasource/data_source.dart';
import 'package:advanced_gpt/features/items/data/models/item.dart';
import 'package:hive/hive.dart';

import '../../../../../../main.dart';

class HiveItemsDataSource implements ItemsLocalDataSource {
  final itemsBox = Hive.box<ItemModel>(itemsBoxName);

  @override
  Future<Id> createItem(String title, String body, String categoryId) async {
    final id = randomId();
    final item = ItemModel(
      id: id.id,
      title: title,
      body: body,
      categoryId: categoryId,
    );
    await itemsBox.put(id.id, item);
    return id;
  }

  @override
  Future<void> deleteItem(String id) async {
    await itemsBox.delete(id);
  }

  @override
  Future<ItemModel> getItem(String id) async {
    final item = itemsBox.get(id);
    if (item == null) {
      throw Exception("Item not found");
    }
    return item;
  }

  @override
  Future<ItemsModel> listItemsByCategoryId(String categoryId) async {
    final items = itemsBox.values
        .where(
          (item) => item.categoryId == categoryId,
        )
        .toList();
    return ItemsModel(items: items);
  }

  @override
  Future<void> deleteItems(String categoryId) async {
    final itemsToDelete =
        itemsBox.values.where((item) => item.categoryId == categoryId).toList();
    for (final item in itemsToDelete) {
      itemsBox.delete(item.id);
    }
  }
}
