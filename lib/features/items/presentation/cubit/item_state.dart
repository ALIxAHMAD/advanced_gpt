// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'item_cubit.dart';

class ItemState extends Equatable {
  final String itemId;
  final Item item;
  final String errorMessage;
  final bool isItemDeleted;
  const ItemState({
    required this.itemId,
    required this.item,
    required this.errorMessage,
    required this.isItemDeleted,
  });

  @override
  List<Object> get props => [item, itemId, errorMessage, isItemDeleted];

  factory ItemState.init() {
    return ItemState(
      item: Item(
        body: "",
        title: "",
        id: "",
        categoryId: "",
      ),
      itemId: "",
      errorMessage: "",
      isItemDeleted: false,
    );
  }

  ItemState copyWith({
    String? itemId,
    Item? item,
    String? errorMessage,
    bool? isItemDeleted,
  }) {
    return ItemState(
      itemId: itemId ?? this.itemId,
      item: item ?? this.item,
      errorMessage: errorMessage ?? this.errorMessage,
      isItemDeleted: isItemDeleted ?? this.isItemDeleted,
    );
  }
}
