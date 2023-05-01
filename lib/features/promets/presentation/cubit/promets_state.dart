// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'promets_cubit.dart';

class PrometsState extends Equatable {
  final String errorMessage;
  final Promets promets;
  final Promet newPromet;
  final Promet prometToUpdate;
  const PrometsState({
    required this.errorMessage,
    required this.promets,
    required this.newPromet,
    required this.prometToUpdate,
  });

  @override
  List<Object> get props => [errorMessage, promets, newPromet, prometToUpdate];

  factory PrometsState.init() {
    return PrometsState(
      prometToUpdate: Promet.empty(),
      newPromet: Promet.empty(),
      errorMessage: "",
      promets: Promets(promets: []),
    );
  }

  PrometsState copyWith({
    String? errorMessage,
    Promets? promets,
    Promet? newPromet,
    Promet? prometToUpdate,
  }) {
    return PrometsState(
      errorMessage: errorMessage ?? this.errorMessage,
      promets: promets ?? this.promets,
      newPromet: newPromet ?? this.newPromet,
      prometToUpdate: prometToUpdate ?? this.prometToUpdate,
    );
  }
}
