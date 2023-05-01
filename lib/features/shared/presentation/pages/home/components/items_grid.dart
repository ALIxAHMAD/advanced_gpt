import 'package:advanced_gpt/core/router/router.gr.dart';
import 'package:advanced_gpt/core/util/constants/colors.dart';
import 'package:advanced_gpt/features/items/domain/entities/item.dart';
import 'package:advanced_gpt/features/shared/presentation/cubit/home/home_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/add_item_button.dart';

class ItemsGrid extends StatelessWidget {
  const ItemsGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.only(top: 28),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              childAspectRatio: 4 / 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: state.items.items.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return const AddItemButton();
              }
              final item = state.items.items[index - 1];
              return ItemGridTile(item: item);
            },
          ),
        );
      },
    );
  }
}

class ItemGridTile extends StatelessWidget {
  const ItemGridTile({
    super.key,
    required this.item,
  });

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          AutoRouter.of(context).replaceAll([ItemRoute(itemId: item.id)]);
        },
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: kGreyColor, borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              item.title,
              maxLines: 3,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
