import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/router/router.gr.dart';
import '../../cubit/item_cubit.dart';
import '../../widgets/delete_item_dialog.dart';

class ItemBar extends StatelessWidget {
  const ItemBar({
    Key? key,
    required this.title,
  }) : super(key: key);
  final String title;

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<ItemCubit>(context);
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 1.2,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () {
                  AutoRouter.of(context).replaceAll([const HomeRoute()]);
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      Widget dialog = const DeleteItemDialog();
                      return BlocProvider<ItemCubit>.value(
                        value: cubit,
                        child: dialog,
                      );
                    },
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
