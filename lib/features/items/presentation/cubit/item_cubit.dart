import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/items/domain/usecases/delete_item.dart';
import 'package:advanced_gpt/features/items/domain/usecases/get_item.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/item.dart';

part 'item_state.dart';

class ItemCubit extends Cubit<ItemState> {
  final GetItemUseCase getItemUseCase;
  final DeleteItemUseCase deleteItemUseCase;
  ItemCubit({required ItemsRepository repository})
      : getItemUseCase = GetItemUseCase(repository),
        deleteItemUseCase = DeleteItemUseCase(repository),
        super(ItemState.init());

  void init(String itemId) async {
    final response = await getItemUseCase(itemId);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        emit(state.copyWith(item: r));
      },
    );
  }

  void deleteItem() async {
    emit(state.copyWith(errorMessage: ""));
    final response = await deleteItemUseCase(state.item.id);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        emit(state.copyWith(isItemDeleted: true));
      },
    );
  }

  void clearErrorMessage() {
    emit(state.copyWith(errorMessage: ""));
  }
}
