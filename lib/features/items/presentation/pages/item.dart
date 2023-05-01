// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/core/router/router.gr.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/items/presentation/cubit/item_cubit.dart';

import '../../../../core/util/constants/colors.dart';
import '../../../../core/util/widgets/error_dialog.dart';
import '../widgets/delete_item_dialog.dart';
import 'components/item_bar.dart';
import 'components/item_body_card.dart';

@RoutePage()
class ItemPage extends StatefulWidget {
  const ItemPage({
    Key? key,
    required this.itemId,
  }) : super(key: key);
  final String itemId;

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  late final ItemCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = ItemCubit(
      repository: RepositoryProvider.of<ItemsRepository>(context),
    );
    cubit.init(widget.itemId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ItemCubit>(
      create: (context) => cubit,
      child: ItemScreenWeb(cubit: cubit),
    );
  }
}

class ItemScreenWeb extends StatelessWidget {
  const ItemScreenWeb({
    super.key,
    required this.cubit,
  });

  final ItemCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ItemCubit, ItemState>(
      bloc: cubit,
      listener: (context, state) {
        if (state.isItemDeleted) {
          AutoRouter.of(context).replaceAll([const HomeRoute()]);
        }
        if (state.errorMessage != "") {
          showDialog(
            context: context,
            builder: (context) {
              return ErrorDialog(message: state.errorMessage);
            },
          );
          cubit.clearErrorMessage();
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Row(children: [
            const Spacer(),
            Expanded(
                flex: 4,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ItemBar(title: state.item.title),
                      const ItemBodyCard(),
                    ],
                  ),
                )),
            const Spacer(),
          ]),
        );
      },
    );
  }
}
