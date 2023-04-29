// ignore_for_file: public_member_api_docs, sort_constructors_first

// Our item core entity
class Item {
  final String title;
  final String body;
  final String categoryId;
  final String id;
  Item({
    required this.title,
    required this.body,
    required this.categoryId,
    required this.id,
  });
}

// Our items core entity
class Items {
  final List<Item> items;
  Items({
    required this.items,
  });
}

// Item body completion entity
class ItemBodyCompletion {
  final String body;
  ItemBodyCompletion({
    required this.body,
  });
}
