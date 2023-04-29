import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../categories/domain/entities/category.dart';
import '../../../../categories/domain/repositories/category.dart';
import '../../../../categories/domain/usecases/create_category.dart';
import '../../../../categories/domain/usecases/delete_category.dart';
import '../../../../categories/domain/usecases/list_categories.dart';
import '../../../../categories/domain/usecases/update_category.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final ListCategoriesUseCase listCategoriesUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;

  HomeCubit({required CategoriesRepository repository})
      : createCategoryUseCase = CreateCategoryUseCase(repository),
        listCategoriesUseCase = ListCategoriesUseCase(repository),
        updateCategoryUseCase = UpdateCategoryUseCase(repository),
        deleteCategoryUseCase = DeleteCategoryUseCase(repository),
        super(HomeState.init());

  void init() async {
    final response = await listCategoriesUseCase();
    response.fold((l) {
      emit(state.copyWith(errorMessage: l.message));
    }, (r) {
      emit(state.copyWith(categories: r));
    });
  }

  void deleteCategory(String id) async {
    final response = await deleteCategoryUseCase(id);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        final categories = state.categories.categories
          ..removeWhere((element) => element.id == id);
        emit(state.copyWith(
          categories: Categories(categories: categories),
          selectedCategoryIndex: 0,
        ));
      },
    );
  }

  void createCategory(String name) async {
    if (name == "") {
      return;
    }
    final response = await createCategoryUseCase(name);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        final categories = Categories(
          categories: state.categories.categories
            ..add(
              Category(
                name: name,
                id: r.id,
              ),
            ),
        );
        emit(state.copyWith(categories: categories));
      },
    );
  }

  void updateCategory(String name, String id) async {
    final response = await updateCategoryUseCase(name, id);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        int index = state.categories.categories.indexWhere(
          (element) => element.id == id,
        );
        final categories = Categories(categories: state.categories.categories);
        categories.categories[index] = Category(id: id, name: name);
        emit(state.copyWith(categories: categories));
      },
    );
  }

  void selectCategory(int index) async {
    emit(state.copyWith(selectedCategoryIndex: index));
  }
}
