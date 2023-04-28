// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'home_cubit.dart';

class HomeState extends Equatable {
  final Categories categories;
  final String errorMessage;
  final int selectedCategoryIndex;
  const HomeState({
    required this.categories,
    required this.errorMessage,
    required this.selectedCategoryIndex,
  });

  @override
  List<Object> get props => [categories, errorMessage, selectedCategoryIndex];

  factory HomeState.init() {
    return HomeState(
      categories: Categories(categories: []),
      errorMessage: "",
      selectedCategoryIndex: 0,
    );
  }

  HomeState copyWith({
    Categories? categories,
    String? errorMessage,
    int? selectedCategoryIndex,
  }) {
    return HomeState(
      categories: categories ?? this.categories,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
    );
  }
}
