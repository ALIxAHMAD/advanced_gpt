import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/items.dart';
import '../../domain/usecases/delete_item.dart';
import '../../domain/usecases/get_item.dart';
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
