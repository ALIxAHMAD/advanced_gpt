// ignore_for_file: public_member_api_docs, sort_constructors_first

// Our Category core entity
class Category {
  final String name;
  final String id;
  Category({
    required this.name,
    required this.id,
  });
}

// Our Categories core entity
class Categories {
  final List<Category> categories;
  Categories({
    required this.categories,
  });
}
