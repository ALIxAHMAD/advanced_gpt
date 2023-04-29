// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:hive/hive.dart';

import 'package:advanced_gpt/features/items/domain/entities/item.dart';

part 'item.g.dart';

@HiveType(typeId: 1)
class ItemModel {
  @HiveField(0)
  final String title;
  @HiveField(1)
  final String body;
  @HiveField(2)
  final String categoryId;
  @HiveField(3)
  final String id;

  ItemModel({
    required this.title,
    required this.body,
    required this.categoryId,
    required this.id,
  });

  // Map the item model to entity item
  Item toEntityItem() {
    return Item(
      title: title,
      body: body,
      categoryId: categoryId,
      id: id,
    );
  }
}

class ItemsModel {
  final List<ItemModel> items;
  ItemsModel({
    required this.items,
  });

  // Map the items model to entity items
  Items toEntityItems() {
    return Items(
      items: items.map((e) => e.toEntityItem()).toList(),
    );
  }
}
