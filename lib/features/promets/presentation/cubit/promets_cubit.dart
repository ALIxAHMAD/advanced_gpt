import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:advanced_gpt/features/promets/domain/usecases/create_promet.dart';
import 'package:advanced_gpt/features/promets/domain/usecases/delete_promet.dart';
import 'package:advanced_gpt/features/promets/domain/usecases/list_promets.dart';
import 'package:advanced_gpt/features/promets/domain/usecases/update_promet.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/promet.dart';

part 'promets_state.dart';

class PrometsCubit extends Cubit<PrometsState> {
  final ListPrometsUseCase listPrometsUseCase;
  final UpdatePrometUseCase updatePrometUseCase;
  final DeletePrometUseCase deletePrometUseCase;
  final CreatePrometUseCase createPrometUseCase;
  PrometsCubit({required PrometsRepository repository})
      : createPrometUseCase = CreatePrometUseCase(repository),
        deletePrometUseCase = DeletePrometUseCase(repository),
        listPrometsUseCase = ListPrometsUseCase(repository),
        updatePrometUseCase = UpdatePrometUseCase(repository),
        super(
          PrometsState.init(),
        );

  void init() async {
    final response = await listPrometsUseCase();
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        emit(state.copyWith(promets: r));
      },
    );
  }

  void newPrometOnChange({
    String? system,
    String? user,
    String? assistant,
  }) {
    emit(state.copyWith(
      newPromet: Promet(
        system: system ?? state.newPromet.system,
        user: user ?? state.newPromet.user,
        assistant: assistant ?? state.newPromet.assistant,
        id: state.newPromet.id,
      ),
    ));
  }

  void clearErrorMessage() {
    emit(state.copyWith(errorMessage: ""));
  }

  void selectPrometToUpdate(String id) {
    final promet =
        state.promets.promets.firstWhere((element) => element.id == id);
    emit(state.copyWith(prometToUpdate: promet));
  }

  void onUpdatePrometChange({
    String? system,
    String? user,
    String? assistant,
  }) {
    emit(state.copyWith(
      prometToUpdate: Promet(
        system: system ?? state.prometToUpdate.system,
        user: user ?? state.prometToUpdate.user,
        assistant: assistant ?? state.prometToUpdate.assistant,
        id: state.prometToUpdate.id,
      ),
    ));
  }

  void deletePromet(String id) async {
    emit(state.copyWith(errorMessage: ""));
    final response = await deletePrometUseCase(id);
    response.fold(
      (l) {
        emit(state.copyWith(errorMessage: l.message));
      },
      (r) {
        final promets = Promets(
          promets: state.promets.promets
            ..removeWhere((element) => element.id == id),
        );
        emit(state.copyWith(promets: promets));
      },
    );
  }

  void createPromet() async {
    if (state.newPromet.assistant == "" &&
        state.newPromet.user == "" &&
        state.newPromet.system == "") {
      return;
    }
    emit(state.copyWith(errorMessage: ""));
    final response = await createPrometUseCase(
      state.newPromet.system,
      state.newPromet.user,
      state.newPromet.assistant,
    );
    response.fold(
      (l) {
        emit(
          state.copyWith(
            errorMessage: l.message,
            newPromet: Promet.empty(),
          ),
        );
      },
      (r) {
        final promets = Promets(
          promets: state.promets.promets
            ..add(
              Promet(
                system: state.newPromet.system,
                user: state.newPromet.user,
                assistant: state.newPromet.assistant,
                id: r.id,
              ),
            ),
        );

        emit(state.copyWith(newPromet: Promet.empty(), promets: promets));
      },
    );
  }

  void updatePromet() async {
    if (state.prometToUpdate == Promet.empty()) {
      return;
    }
    emit(state.copyWith(errorMessage: ""));
    final response = await updatePrometUseCase(
      state.prometToUpdate.id,
      state.prometToUpdate.system,
      state.prometToUpdate.user,
      state.prometToUpdate.assistant,
    );
    response.fold(
      (l) {
        emit(
          state.copyWith(
            errorMessage: l.message,
            prometToUpdate: Promet.empty(),
          ),
        );
      },
      (r) {
        int index = state.promets.promets.indexWhere(
          (element) => element.id == state.prometToUpdate.id,
        );
        final promets = Promets(promets: state.promets.promets);
        promets.promets[index] = state.prometToUpdate;
        emit(state.copyWith(prometToUpdate: Promet.empty()));
      },
    );
  }
}
