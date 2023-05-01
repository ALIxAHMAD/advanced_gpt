import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../categories/domain/entities/category.dart';
import '../../../cubit/home/home_cubit.dart';
import 'add_update_category_dialog.dart';
import 'delete_category_dialog.dart';

class UpdateDeleteCategoryMenu extends StatelessWidget {
  const UpdateDeleteCategoryMenu({
    Key? key,
    required this.category,
  }) : super(key: key);
  final Category category;

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<HomeCubit>(context);
    return PopupMenuButton(
      tooltip: '',
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            onTap: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (context) {
                    Widget dialog = DeleteCategoryDialog(category: category);
                    return BlocProvider<HomeCubit>.value(
                      value: cubit,
                      child: dialog,
                    );
                  },
                );
              });
            },
            child: const Text("Delete"),
          ),
          PopupMenuItem(
            onTap: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (context) {
                    Widget dialog = AddUpdateCategoryDialog(id: category.id);
                    return BlocProvider<HomeCubit>.value(
                      value: cubit,
                      child: dialog,
                    );
                  },
                );
              });
            },
            child: const Text("Update"),
          ),
        ];
      },
    );
  }
}
