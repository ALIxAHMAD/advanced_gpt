import 'package:advanced_gpt/features/items/domain/entities/item.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/items/domain/usecases/create_item.dart';
import 'package:advanced_gpt/features/items/domain/usecases/item_body_completion.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'create_item_state.dart';

class CreateItemCubit extends Cubit<CreateItemState> {
  final CreateItemUSeCase createItemUSeCase;
  final ItemBodyCompletionUseCase itemBodyCompletionUseCase;
  CreateItemCubit({required ItemsRepository itemsRepository})
      : createItemUSeCase = CreateItemUSeCase(itemsRepository),
        itemBodyCompletionUseCase = ItemBodyCompletionUseCase(itemsRepository),
        super(CreateItemState.init());

  void init(String categoryId) {
    emit(state.copyWith(categoryId: categoryId));
  }

  void userOnChange(String user) {
    emit(state.copyWith(user: user));
  }

  void systemOnChange(String system) {
    emit(state.copyWith(system: system));
  }

  void assistantOnChange(String assistant) {
    emit(state.copyWith(assistant: assistant));
  }

  void titleOnChange(String title) {
    emit(state.copyWith(title: title));
  }

  void getBodyCompletion() async {
    if (state.system == "" && state.user == "" && state.assistant == "") {
      return;
    }
    emit(state.copyWith(errorMessage: "", isLoading: true));
    final response = await itemBodyCompletionUseCase(
      state.system,
      state.user,
      state.assistant,
    );
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message, isLoading: false));
      },
      (r) {
        emit(state.copyWith(isLoading: false, body: r.body));
      },
    );
  }

  void createItem() async {
    if (state.title == "" || state.body == "") {
      return;
    }
    emit(state.copyWith(errorMessage: ""));
    final response = await createItemUSeCase(
      state.title,
      state.body,
      state.categoryId,
    );
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message, isLoading: false));
      },
      (r) {
        emit(state.copyWith(isLoading: false, itemId: r.id));
      },
    );
  }
}
