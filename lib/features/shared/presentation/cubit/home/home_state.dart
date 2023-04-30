// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'home_cubit.dart';

class HomeState extends Equatable {
  final Categories categories;
  final String errorMessage;
  final String selectedCategoryId;
  final Items items;
  const HomeState({
    required this.categories,
    required this.errorMessage,
    required this.selectedCategoryId,
    required this.items,
  });

  @override
  List<Object> get props =>
      [categories, errorMessage, items, selectedCategoryId];

  factory HomeState.init() {
    return HomeState(
      selectedCategoryId: "",
      items: Items(items: []),
      categories: Categories(categories: []),
      errorMessage: "",
    );
  }

  HomeState copyWith({
    Categories? categories,
    String? errorMessage,
    String? selectedCategoryId,
    Items? items,
  }) {
    return HomeState(
      categories: categories ?? this.categories,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      items: items ?? this.items,
    );
  }
}
