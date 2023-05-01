import 'package:advanced_gpt/features/items/domain/entities/item.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/items/domain/usecases/list_items_by_category_id.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../categories/domain/entities/category.dart';
import '../../../../categories/domain/repositories/category.dart';
import '../../../../categories/domain/usecases/create_category.dart';
import '../../../../categories/domain/usecases/delete_category.dart';
import '../../../../categories/domain/usecases/list_categories.dart';
import '../../../../categories/domain/usecases/update_category.dart';
import '../../../../items/domain/usecases/delete_items.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  // categories use cases
  final ListCategoriesUseCase listCategoriesUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;
  // items use cases
  final ListItemsByCategoryIdUseCase listItemsByCategoryIdUseCase;
  final DeleteItemsUseCase deleteItemsUseCase;

  HomeCubit({
    required CategoriesRepository categoriesRepository,
    required ItemsRepository itemsRepository,
  })  : createCategoryUseCase = CreateCategoryUseCase(categoriesRepository),
        listCategoriesUseCase = ListCategoriesUseCase(categoriesRepository),
        updateCategoryUseCase = UpdateCategoryUseCase(categoriesRepository),
        deleteCategoryUseCase = DeleteCategoryUseCase(categoriesRepository),
        listItemsByCategoryIdUseCase = ListItemsByCategoryIdUseCase(
          itemsRepository,
        ),
        deleteItemsUseCase = DeleteItemsUseCase(itemsRepository),
        super(HomeState.init());

  void init() async {
    emit(state.copyWith(errorMessage: ""));
    final response = await listCategoriesUseCase();
    response.fold((l) {
      emit(state.copyWith(errorMessage: l.message));
    }, (r) {
      emit(state.copyWith(categories: r));
    });
  }

  void deleteCategory(String id) async {
    emit(state.copyWith(errorMessage: ""));
    deleteItems(id);
    if (state.errorMessage != "") {
      return;
    }
    final response = await deleteCategoryUseCase(id);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        final categories = state.categories.categories
          ..removeWhere((element) => element.id == id);
        emit(state.copyWith(categories: Categories(categories: categories)));
        if (state.selectedCategoryId == id) {
          emit(state.copyWith(
            selectedCategoryId: "",
          ));
        }
      },
    );
  }

  void clearErrorMessage() {
    emit(state.copyWith(errorMessage: ""));
  }

  void deleteItems(String categoryId) async {
    final response = await deleteItemsUseCase(categoryId);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {},
    );
  }

  void createCategory(String name) async {
    if (name == "") {
      return;
    }
    emit(state.copyWith(errorMessage: ""));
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
    emit(state.copyWith(errorMessage: ""));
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

  void selectCategory(String id) async {
    emit(state.copyWith(errorMessage: ""));
    final selectedCategoryId = id;
    final response = await listItemsByCategoryIdUseCase(selectedCategoryId);
    response.fold((l) {
      emit(state.copyWith(errorMessage: l.message));
    }, (r) {
      emit(state.copyWith(
        items: r,
        selectedCategoryId: selectedCategoryId,
      ));
    });
  }
}
