// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'create_item_cubit.dart';

class CreateItemState extends Equatable {
  final String categoryId;
  final String title;
  final String body;
  final String system;
  final String user;
  final String assistant;
  final String errorMessage;
  final bool isLoading;
  final String itemId;
  final Promet promet;
  final Promets promets;
  final bool isGenerating;

  const CreateItemState({
    required this.categoryId,
    required this.title,
    required this.body,
    required this.system,
    required this.user,
    required this.assistant,
    required this.errorMessage,
    required this.isLoading,
    required this.itemId,
    required this.promet,
    required this.promets,
    required this.isGenerating,
  });

  @override
  List<Object> get props => [
        categoryId,
        title,
        body,
        errorMessage,
        isLoading,
        user,
        assistant,
        system,
        itemId,
        promet,
        promets,
        isGenerating,
      ];

  factory CreateItemState.init() {
    return CreateItemState(
      isGenerating: false,
      categoryId: "",
      title: "",
      body: "",
      system: "",
      user: "",
      assistant: "",
      errorMessage: "",
      itemId: "",
      isLoading: false,
      promet: Promet.empty(),
      promets: Promets(promets: []),
    );
  }

  CreateItemState copyWith({
    String? categoryId,
    String? title,
    String? body,
    String? system,
    String? user,
    String? assistant,
    String? errorMessage,
    bool? isLoading,
    String? itemId,
    Promet? promet,
    Promets? promets,
    bool? isGenerating,
  }) {
    return CreateItemState(
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      body: body ?? this.body,
      system: system ?? this.system,
      user: user ?? this.user,
      assistant: assistant ?? this.assistant,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      itemId: itemId ?? this.itemId,
      promet: promet ?? this.promet,
      promets: promets ?? this.promets,
      isGenerating: isGenerating ?? this.isGenerating,
    );
  }
}
